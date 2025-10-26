import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';
import 'package:medi_note/core/error/failures.dart';
import 'package:medi_note/core/services/reminder_scheduler.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/task/domain/entities/task.dart';
import 'package:medi_note/features/task/domain/entities/task_form.dart';
import 'package:medi_note/features/task/domain/usecases/create_task_usecase.dart';
import 'package:medi_note/features/task/domain/usecases/delete_task_usecase.dart';
import 'package:medi_note/features/task/domain/usecases/update_task_status_usecase.dart';
import 'package:medi_note/features/task/domain/usecases/update_task_usecase.dart';
import 'package:medi_note/features/task/domain/usecases/watch_tasks_by_patient_usecase.dart';

part 'task_list_state.dart';
part 'task_list_cubit.freezed.dart';

@injectable
class TaskListCubit extends Cubit<TaskListState> {
  TaskListCubit(
    this._watchTasksByPatientUseCase,
    this._createTaskUseCase,
    this._updateTaskUseCase,
    this._updateTaskStatusUseCase,
    this._deleteTaskUseCase,
    this._reminderScheduler,
  ) : super(const TaskListState());

  final WatchTasksByPatientUseCase _watchTasksByPatientUseCase;
  final CreateTaskUseCase _createTaskUseCase;
  final UpdateTaskUseCase _updateTaskUseCase;
  final UpdateTaskStatusUseCase _updateTaskStatusUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;
  final ReminderScheduler _reminderScheduler;

  StreamSubscription<Either<Failure, List<TaskEntity>>>? _subscription;
  final Map<int, _ReminderSnapshot> _reminderCache = {};

  void watchTasks(PatientEntity patient) {
    final patientId = patient.id;
    if (patientId == null) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Patient reference missing',
          patient: patient,
        ),
      );
      return;
    }

    emit(state.copyWith(isLoading: true, errorMessage: null, patient: patient));

    _subscription?.cancel();
    _subscription = _watchTasksByPatientUseCase(patientId).listen((result) {
      result.fold(
        (failure) => emit(
          state.copyWith(isLoading: false, errorMessage: failure.message),
        ),
        (tasks) {
          emit(
            state.copyWith(isLoading: false, tasks: tasks, errorMessage: null),
          );
          unawaited(_syncReminders(tasks));
        },
      );
    });
  }

  void setFilter(TaskStatus? filter) {
    emit(state.copyWith(filter: filter));
  }

  Future<bool> addTask(TaskForm form) async {
    emit(state.copyWith(isActionInProgress: true, errorMessage: null));
    final result = await _createTaskUseCase(form);
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (_) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            lastMessage: 'Task created',
          ),
        );
        return true;
      },
    );
  }

  Future<bool> updateTask(TaskEntity task) async {
    emit(state.copyWith(isActionInProgress: true, errorMessage: null));
    final result = await _updateTaskUseCase(task);
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (updated) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            lastMessage: updated ? 'Task updated' : null,
          ),
        );
        return updated;
      },
    );
  }

  Future<bool> changeStatus(
    int taskId,
    TaskStatus status, {
    DateTime? reminderAt,
    TaskRepeatInterval? repeatInterval,
  }) async {
    emit(state.copyWith(isActionInProgress: true, errorMessage: null));
    final result = await _updateTaskStatusUseCase(
      UpdateTaskStatusParams(
        id: taskId,
        status: status,
        reminderAt: reminderAt,
        repeatInterval: repeatInterval,
      ),
    );
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (_) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            lastMessage: () {
              switch (status) {
                case TaskStatus.done:
                  return 'Task completed';
                case TaskStatus.snooze:
                  return 'Task snoozed';
                case TaskStatus.pending:
                  return 'Task reopened';
              }
            }(),
          ),
        );
        return true;
      },
    );
  }

  Future<bool> deleteTask(int id) async {
    emit(state.copyWith(isActionInProgress: true, errorMessage: null));
    final result = await _deleteTaskUseCase(id);
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (_) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            lastMessage: 'Task deleted',
          ),
        );
        unawaited(_reminderScheduler.cancelTaskReminder(id));
        _reminderCache.remove(id);
        return true;
      },
    );
  }

  void clearFeedback() {
    emit(state.copyWith(errorMessage: null, lastMessage: null));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }

  Future<void> _syncReminders(List<TaskEntity> tasks) async {
    if (tasks.isEmpty) {
      for (final entry in _reminderCache.entries.toList()) {
        await _reminderScheduler.cancelTaskReminder(entry.key);
        _reminderCache.remove(entry.key);
      }
      return;
    }

    await _reminderScheduler.ensureInitialized();
    final ids = <int>{};

    for (final task in tasks) {
      if (task.id == null) continue;
      final taskId = task.id!;
      ids.add(taskId);
      final snapshot = _ReminderSnapshot(
        reminderAt: task.reminderAt,
        status: task.status,
        repeatInterval: task.repeatInterval,
      );

      if (task.reminderAt == null || task.status == TaskStatus.done) {
        if (_reminderCache.remove(taskId) != null) {
          await _reminderScheduler.cancelTaskReminder(taskId);
        }
        continue;
      }

      final previous = _reminderCache[taskId];
      if (previous == snapshot) {
        continue;
      }

      final patientName = state.patient?.fullName;
      final body = task.description?.isNotEmpty == true
          ? task.description
          : (patientName != null ? 'Patient: $patientName' : null);

      await _reminderScheduler.scheduleTaskReminder(
        taskId: taskId,
        title: task.title,
        body: body,
        scheduledAt: task.reminderAt!,
        repeatInterval: task.repeatInterval,
      );

      _reminderCache[taskId] = snapshot;
    }

    final removed = _reminderCache.keys
        .where((taskId) => !ids.contains(taskId))
        .toList();
    for (final taskId in removed) {
      await _reminderScheduler.cancelTaskReminder(taskId);
      _reminderCache.remove(taskId);
    }
  }
}

class _ReminderSnapshot {
  const _ReminderSnapshot({
    required this.reminderAt,
    required this.status,
    required this.repeatInterval,
  });

  final DateTime? reminderAt;
  final TaskStatus status;
  final TaskRepeatInterval repeatInterval;

  @override
  bool operator ==(Object other) {
    return other is _ReminderSnapshot &&
        other.reminderAt == reminderAt &&
        other.status == status &&
        other.repeatInterval == repeatInterval;
  }

  @override
  int get hashCode => Object.hash(reminderAt, status, repeatInterval);
}
