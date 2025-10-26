import 'package:medi_note/features/dashboard/data/datasources/dashboard_dao.dart';
import 'package:medi_note/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:medi_note/features/dashboard/domain/entities/upcoming_reminder.dart';

extension DashboardSummaryMapper on DashboardSummaryData {
  DashboardSummary toDomain() {
    return DashboardSummary(
      totalPatients: counts.totalPatients,
      pendingTasks: counts.pendingTasks,
      upcomingReminders: upcomingReminders
          .map((reminder) => reminder.toDomain())
          .toList(growable: false),
    );
  }
}

extension UpcomingReminderMapper on UpcomingReminderData {
  UpcomingReminder toDomain() {
    return UpcomingReminder(
      taskId: task.id,
      patientId: patient.id,
      patientName: patient.fullName,
      title: task.title,
      status: task.status,
      reminderAt: task.reminderAt!,
    );
  }
}
