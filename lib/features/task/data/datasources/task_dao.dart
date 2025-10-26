import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';
import 'package:medi_note/core/database/app_database.dart';

part 'task_dao.g.dart';

@lazySingleton
@DriftAccessor(tables: [PatientTasks])
class TaskDao extends DatabaseAccessor<AppDatabase> with _$TaskDaoMixin {
  TaskDao(super.db);

  Stream<List<TaskRow>> watchTasksByPatient(int patientId) {
    return (select(patientTasks)
          ..where((tbl) => tbl.patientId.equals(patientId))
          ..where((tbl) => tbl.archived.equals(false))
          ..orderBy([
            (tbl) =>
                OrderingTerm(expression: tbl.dueAt, mode: OrderingMode.asc),
            (tbl) => OrderingTerm(
              expression: tbl.createdAt,
              mode: OrderingMode.desc,
            ),
          ]))
        .watch();
  }

  Future<TaskRow?> findById(int id) {
    return (select(
      patientTasks,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertTask(PatientTasksCompanion entry) {
    return into(patientTasks).insert(entry);
  }

  Future<int> updateTaskEntry(PatientTasksCompanion entry) {
    return (update(patientTasks)..whereSamePrimaryKey(entry)).write(entry);
  }

  Future<int> updateTaskStatus(
    int id, {
    required TaskStatus status,
    DateTime? reminderAt,
    TaskRepeatInterval? repeatInterval,
  }) {
    return (update(patientTasks)..where((tbl) => tbl.id.equals(id))).write(
      PatientTasksCompanion(
        status: Value(status),
        reminderAt: Value(reminderAt),
        repeatInterval: repeatInterval != null
            ? Value(repeatInterval)
            : const Value.absent(),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> deleteTask(int id) {
    return (delete(patientTasks)..where((tbl) => tbl.id.equals(id))).go();
  }
}
