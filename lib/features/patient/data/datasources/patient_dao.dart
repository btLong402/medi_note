import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/database/app_database.dart';

part 'patient_dao.g.dart';

@lazySingleton
@DriftAccessor(tables: [Patients])
class PatientDao extends DatabaseAccessor<AppDatabase> with _$PatientDaoMixin {
  PatientDao(super.db);

  Stream<List<PatientRow>> watchActivePatients() {
    return (select(patients)
          ..where((tbl) => tbl.archived.equals(false))
          ..orderBy([(tbl) => OrderingTerm(expression: tbl.fullName)]))
        .watch();
  }

  Future<PatientRow?> findById(int id) {
    return (select(
      patients,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertPatient(PatientsCompanion entry) {
    return into(patients).insert(entry);
  }

  Future<int> updatePatientEntry(PatientsCompanion entry) {
    return (update(patients)..whereSamePrimaryKey(entry)).write(entry);
  }

  Future<int> archivePatient(int id, {required bool archived}) {
    return (update(patients)..where((tbl) => tbl.id.equals(id))).write(
      PatientsCompanion(
        archived: Value(archived),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> deletePatient(int id) {
    return (delete(patients)..where((tbl) => tbl.id.equals(id))).go();
  }
}
