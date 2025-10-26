import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/error/failures.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/patient/domain/entities/patient_form.dart';
import 'package:medi_note/features/patient/domain/usecases/archive_patient_usecase.dart';
import 'package:medi_note/features/patient/domain/usecases/create_patient_usecase.dart';
import 'package:medi_note/features/patient/domain/usecases/delete_patient_usecase.dart';
import 'package:medi_note/features/patient/domain/usecases/update_patient_usecase.dart';
import 'package:medi_note/features/patient/domain/usecases/watch_patients_usecase.dart';

part 'patient_list_state.dart';
part 'patient_list_cubit.freezed.dart';

@injectable
class PatientListCubit extends Cubit<PatientListState> {
  PatientListCubit(
    this._watchPatientsUseCase,
    this._createPatientUseCase,
    this._updatePatientUseCase,
    this._archivePatientUseCase,
    this._deletePatientUseCase,
  ) : super(const PatientListState());

  final WatchPatientsUseCase _watchPatientsUseCase;
  final CreatePatientUseCase _createPatientUseCase;
  final UpdatePatientUseCase _updatePatientUseCase;
  final ArchivePatientUseCase _archivePatientUseCase;
  final DeletePatientUseCase _deletePatientUseCase;

  StreamSubscription<Either<Failure, List<PatientEntity>>>? _subscription;

  void watchPatients() {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    _subscription?.cancel();
    _subscription = _watchPatientsUseCase().listen((result) {
      result.fold(
        (failure) => emit(
          state.copyWith(isLoading: false, errorMessage: failure.message),
        ),
        (patients) => emit(
          state.copyWith(
            isLoading: false,
            patients: patients,
            errorMessage: null,
          ),
        ),
      );
    });
  }

  Future<bool> addPatient(PatientForm form) async {
    emit(
      state.copyWith(
        isActionInProgress: true,
        errorMessage: null,
        lastCreatedPatientId: null,
      ),
    );

    final result = await _createPatientUseCase(form);
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (id) {
        emit(
          state.copyWith(isActionInProgress: false, lastCreatedPatientId: id),
        );
        return true;
      },
    );
  }

  Future<bool> updatePatient(PatientEntity patient) async {
    emit(state.copyWith(isActionInProgress: true, errorMessage: null));
    final result = await _updatePatientUseCase(patient);
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (updated) {
        emit(state.copyWith(isActionInProgress: false));
        return updated;
      },
    );
  }

  Future<bool> archivePatient(int id, {required bool archived}) async {
    emit(state.copyWith(isActionInProgress: true, errorMessage: null));
    final result = await _archivePatientUseCase(
      ArchivePatientParams(id: id, archived: archived),
    );
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (_) {
        emit(state.copyWith(isActionInProgress: false));
        return true;
      },
    );
  }

  Future<bool> deletePatient(int id) async {
    emit(state.copyWith(isActionInProgress: true, errorMessage: null));
    final result = await _deletePatientUseCase(id);
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            isActionInProgress: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (_) {
        emit(state.copyWith(isActionInProgress: false));
        return true;
      },
    );
  }

  void clearFeedback() {
    emit(state.copyWith(errorMessage: null, lastCreatedPatientId: null));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
