import 'package:equatable/equatable.dart';

import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';

class TaskEntity extends Equatable {
  const TaskEntity({
    this.id,
    required this.patientId,
    required this.title,
    this.description,
    this.status = TaskStatus.pending,
    this.dueAt,
    this.reminderAt,
    this.repeatInterval = TaskRepeatInterval.none,
    this.archived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final int patientId;
  final String title;
  final String? description;
  final TaskStatus status;
  final DateTime? dueAt;
  final DateTime? reminderAt;
  final TaskRepeatInterval repeatInterval;
  final bool archived;
  final DateTime createdAt;
  final DateTime updatedAt;

  TaskEntity copyWith({
    int? id,
    int? patientId,
    String? title,
    String? description,
    TaskStatus? status,
    DateTime? dueAt,
    DateTime? reminderAt,
    TaskRepeatInterval? repeatInterval,
    bool? archived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TaskEntity(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      dueAt: dueAt ?? this.dueAt,
      reminderAt: reminderAt ?? this.reminderAt,
      repeatInterval: repeatInterval ?? this.repeatInterval,
      archived: archived ?? this.archived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    patientId,
    title,
    description,
    status,
    dueAt,
    reminderAt,
    repeatInterval,
    archived,
    createdAt,
    updatedAt,
  ];
}
