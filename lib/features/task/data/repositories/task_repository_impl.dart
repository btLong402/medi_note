import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';
import 'package:medi_note/core/error/errors.dart';
import 'package:medi_note/core/network/base_repository.dart';
import 'package:medi_note/features/task/data/datasources/task_dao.dart';
import 'package:medi_note/features/task/data/models/task_mapper.dart';
import 'package:medi_note/features/task/domain/entities/task.dart';
import 'package:medi_note/features/task/domain/entities/task_form.dart';
import 'package:medi_note/features/task/domain/repositories/task_repository.dart';

@LazySingleton(as: TaskRepository)
class TaskRepositoryImpl extends BaseRepository implements TaskRepository {
  TaskRepositoryImpl(this._taskDao);

  final TaskDao _taskDao;

  @override
  Stream<Either<Failure, List<TaskEntity>>> watchTasksByPatient(int patientId) {
    return _taskDao
        .watchTasksByPatient(patientId)
        .transform(
          StreamTransformer.fromHandlers(
            handleData: (rows, sink) {
              final tasks = rows.map((row) => row.toEntity()).toList();
              sink.add(Right(tasks));
            },
            handleError: (error, stackTrace, sink) {
              sink.add(Left(_mapError(error)));
            },
          ),
        );
  }

  @override
  Future<Either<Failure, TaskEntity?>> findTaskById(int id) {
    return safeApiCall(() async {
      final row = await _taskDao.findById(id);
      return row?.toEntity();
    });
  }

  @override
  Future<Either<Failure, int>> createTask(TaskForm form) {
    return safeApiCall(() {
      final companion = taskFormToCompanion(form);
      return _taskDao.insertTask(companion);
    });
  }

  @override
  Future<Either<Failure, bool>> updateTask(TaskEntity task) {
    return safeApiCall(() async {
      final companion = taskEntityToCompanion(task);
      final affected = await _taskDao.updateTaskEntry(companion);
      return affected > 0;
    });
  }

  @override
  Future<Either<Failure, void>> updateTaskStatus(
    int id, {
    required TaskStatus status,
    DateTime? reminderAt,
    TaskRepeatInterval? repeatInterval,
  }) {
    return safeApiCall(() async {
      await _taskDao.updateTaskStatus(
        id,
        status: status,
        reminderAt: reminderAt,
        repeatInterval: repeatInterval,
      );
    });
  }

  @override
  Future<Either<Failure, void>> deleteTask(int id) {
    return safeApiCall(() async {
      await _taskDao.deleteTask(id);
    });
  }

  Failure _mapError(Object error) {
    if (error is CacheException) {
      return CacheFailure(error.message);
    }
    if (error is AuthException) {
      return AuthFailure(error.message);
    }
    if (error is ValidationException) {
      return ValidationFailure(error.message);
    }
    if (error is NetworkException) {
      return NetworkFailure(error.message);
    }
    if (error is ServerException) {
      return ServerFailure(error.message);
    }
    return UnknownFailure();
  }
}
