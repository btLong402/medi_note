import 'package:medi_note/core/constants/task_status.dart';

class UpcomingReminder {
  const UpcomingReminder({
    required this.taskId,
    required this.patientId,
    required this.patientName,
    required this.title,
    required this.status,
    required this.reminderAt,
  });

  final int taskId;
  final int patientId;
  final String patientName;
  final String title;
  final TaskStatus status;
  final DateTime reminderAt;
}
