import 'package:drift/drift.dart';

import 'package:medi_note/core/database/app_database.dart';
import 'package:medi_note/features/task/domain/entities/task.dart';
import 'package:medi_note/features/task/domain/entities/task_form.dart';

extension TaskRowMapper on TaskRow {
  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      patientId: patientId,
      title: title,
      description: description,
      status: status,
      dueAt: dueAt,
      reminderAt: reminderAt,
      repeatInterval: repeatInterval,
      archived: archived,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

PatientTasksCompanion taskFormToCompanion(TaskForm form) {
  final now = DateTime.now();
  return PatientTasksCompanion.insert(
    patientId: form.patientId,
    title: form.title,
    description: Value(form.description),
    status: Value(form.status),
    dueAt: Value(form.dueAt),
    reminderAt: Value(form.reminderAt),
    repeatInterval: Value(form.repeatInterval),
    createdAt: Value(now),
    updatedAt: Value(now),
  );
}

PatientTasksCompanion taskEntityToCompanion(TaskEntity task) {
  if (task.id == null) {
    throw ArgumentError('Task id must be provided for update operations');
  }

  return PatientTasksCompanion(
    id: Value(task.id!),
    patientId: Value(task.patientId),
    title: Value(task.title),
    description: Value(task.description),
    status: Value(task.status),
    dueAt: Value(task.dueAt),
    reminderAt: Value(task.reminderAt),
    repeatInterval: Value(task.repeatInterval),
    archived: Value(task.archived),
    createdAt: Value(task.createdAt),
    updatedAt: Value(DateTime.now()),
  );
}
