import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/error/errors.dart';
import 'package:medi_note/core/network/base_repository.dart';
import 'package:medi_note/features/patient/data/datasources/patient_dao.dart';
import 'package:medi_note/features/patient/data/models/patient_mapper.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/patient/domain/entities/patient_form.dart';
import 'package:medi_note/features/patient/domain/repositories/patient_repository.dart';

@LazySingleton(as: PatientRepository)
class PatientRepositoryImpl extends BaseRepository
    implements PatientRepository {
  PatientRepositoryImpl(this._patientDao);

  final PatientDao _patientDao;

  @override
  Stream<Either<Failure, List<PatientEntity>>> watchPatients() {
    return _patientDao.watchActivePatients().transform(
      StreamTransformer.fromHandlers(
        handleData: (rows, sink) {
          final patients = rows.map((row) => row.toEntity()).toList();
          sink.add(Right(patients));
        },
        handleError: (error, stackTrace, sink) {
          sink.add(Left(_mapError(error)));
        },
      ),
    );
  }

  @override
  Future<Either<Failure, PatientEntity?>> findById(int id) {
    return safeApiCall(() async {
      final row = await _patientDao.findById(id);
      return row?.toEntity();
    });
  }

  @override
  Future<Either<Failure, int>> createPatient(PatientForm form) {
    return safeApiCall(() {
      final companion = patientFormToCompanion(form);
      return _patientDao.insertPatient(companion);
    });
  }

  @override
  Future<Either<Failure, bool>> updatePatient(PatientEntity patient) {
    return safeApiCall(() async {
      final companion = patientEntityToCompanion(patient);
      final affected = await _patientDao.updatePatientEntry(companion);
      return affected > 0;
    });
  }

  @override
  Future<Either<Failure, void>> archivePatient(
    int id, {
    required bool archived,
  }) {
    return safeApiCall(() async {
      await _patientDao.archivePatient(id, archived: archived);
    });
  }

  @override
  Future<Either<Failure, void>> deletePatient(int id) {
    return safeApiCall(() async {
      await _patientDao.deletePatient(id);
    });
  }

  Failure _mapError(Object error) {
    if (error is CacheException) {
      return CacheFailure(error.message);
    }
    if (error is AuthException) {
      return AuthFailure(error.message);
    }
    if (error is ValidationException) {
      return ValidationFailure(error.message);
    }
    if (error is NetworkException) {
      return NetworkFailure(error.message);
    }
    if (error is ServerException) {
      return ServerFailure(error.message);
    }
    return UnknownFailure();
  }
}
