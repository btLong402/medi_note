import 'package:equatable/equatable.dart';

import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';

class TaskForm extends Equatable {
  const TaskForm({
    required this.patientId,
    required this.title,
    this.description,
    this.status = TaskStatus.pending,
    this.dueAt,
    this.reminderAt,
    this.repeatInterval = TaskRepeatInterval.none,
  });

  final int patientId;
  final String title;
  final String? description;
  final TaskStatus status;
  final DateTime? dueAt;
  final DateTime? reminderAt;
  final TaskRepeatInterval repeatInterval;

  TaskForm copyWith({
    int? patientId,
    String? title,
    String? description,
    TaskStatus? status,
    DateTime? dueAt,
    DateTime? reminderAt,
    TaskRepeatInterval? repeatInterval,
  }) {
    return TaskForm(
      patientId: patientId ?? this.patientId,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      dueAt: dueAt ?? this.dueAt,
      reminderAt: reminderAt ?? this.reminderAt,
      repeatInterval: repeatInterval ?? this.repeatInterval,
    );
  }

  @override
  List<Object?> get props => [
    patientId,
    title,
    description,
    status,
    dueAt,
    reminderAt,
    repeatInterval,
  ];
}
