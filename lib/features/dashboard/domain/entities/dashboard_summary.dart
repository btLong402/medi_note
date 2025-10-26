import 'package:medi_note/features/dashboard/domain/entities/upcoming_reminder.dart';

class DashboardSummary {
  const DashboardSummary({
    required this.totalPatients,
    required this.pendingTasks,
    required this.upcomingReminders,
  });

  final int totalPatients;
  final int pendingTasks;
  final List<UpcomingReminder> upcomingReminders;
}
