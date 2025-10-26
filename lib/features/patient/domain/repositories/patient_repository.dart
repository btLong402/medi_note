import 'package:dartz/dartz.dart';

import 'package:medi_note/core/error/failures.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/patient/domain/entities/patient_form.dart';

abstract class PatientRepository {
  Stream<Either<Failure, List<PatientEntity>>> watchPatients();

  Future<Either<Failure, PatientEntity?>> findById(int id);

  Future<Either<Failure, int>> createPatient(PatientForm form);

  Future<Either<Failure, bool>> updatePatient(PatientEntity patient);

  Future<Either<Failure, void>> archivePatient(
    int id, {
    required bool archived,
  });

  Future<Either<Failure, void>> deletePatient(int id);
}
