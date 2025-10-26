import 'package:dartz/dartz.dart';

import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';
import 'package:medi_note/core/error/failures.dart';
import 'package:medi_note/features/task/domain/entities/task.dart';
import 'package:medi_note/features/task/domain/entities/task_form.dart';

abstract class TaskRepository {
  Stream<Either<Failure, List<TaskEntity>>> watchTasksByPatient(int patientId);

  Future<Either<Failure, TaskEntity?>> findTaskById(int id);

  Future<Either<Failure, int>> createTask(TaskForm form);

  Future<Either<Failure, bool>> updateTask(TaskEntity task);

  Future<Either<Failure, void>> updateTaskStatus(
    int id, {
    required TaskStatus status,
    DateTime? reminderAt,
    TaskRepeatInterval? repeatInterval,
  });

  Future<Either<Failure, void>> deleteTask(int id);
}
