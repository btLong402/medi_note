import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/constants/task_status.dart';
import 'package:medi_note/core/database/app_database.dart';

part 'dashboard_dao.g.dart';

class DashboardCountsData {
  const DashboardCountsData({
    required this.totalPatients,
    required this.pendingTasks,
  });

  final int totalPatients;
  final int pendingTasks;
}

class UpcomingReminderData {
  const UpcomingReminderData({required this.task, required this.patient});

  final TaskRow task;
  final PatientRow patient;
}

class DashboardSummaryData {
  const DashboardSummaryData({
    required this.counts,
    required this.upcomingReminders,
  });

  final DashboardCountsData counts;
  final List<UpcomingReminderData> upcomingReminders;
}

@lazySingleton
@DriftAccessor(tables: [Patients, PatientTasks])
class DashboardDao extends DatabaseAccessor<AppDatabase>
    with _$DashboardDaoMixin {
  DashboardDao(super.db);

  Stream<DashboardSummaryData> watchSummary({int upcomingLimit = 5}) {
    final countsQuery = customSelect(
      '''
      SELECT 
        (SELECT COUNT(*) FROM patients WHERE archived = 0) AS total_patients,
        (SELECT COUNT(*) FROM patient_tasks WHERE archived = 0 AND status = ?) AS pending_tasks
      ''',
      variables: [Variable.withString(TaskStatus.pending.name)],
      readsFrom: {patients, patientTasks},
    ).watchSingle();

    return countsQuery.asyncMap((row) async {
      final counts = DashboardCountsData(
        totalPatients: row.read<int>('total_patients'),
        pendingTasks: row.read<int>('pending_tasks'),
      );

      final upcoming = await _getUpcomingReminders(limit: upcomingLimit);
      return DashboardSummaryData(counts: counts, upcomingReminders: upcoming);
    });
  }

  Future<List<UpcomingReminderData>> _getUpcomingReminders({
    required int limit,
  }) async {
    final now = DateTime.now();

    final joinedQuery =
        select(patientTasks).join([
            innerJoin(patients, patients.id.equalsExp(patientTasks.patientId)),
          ])
          ..where(patientTasks.archived.equals(false))
          ..where(patientTasks.reminderAt.isNotNull())
          ..where(patientTasks.reminderAt.isBiggerOrEqualValue(now))
          ..orderBy([
            OrderingTerm(expression: patientTasks.reminderAt),
            OrderingTerm(
              expression: patientTasks.createdAt,
              mode: OrderingMode.desc,
            ),
          ])
          ..limit(limit);

    final rows = await joinedQuery.get();
    return rows
        .map(
          (row) => UpcomingReminderData(
            task: row.readTable(patientTasks),
            patient: row.readTable(patients),
          ),
        )
        .toList(growable: false);
  }
}
