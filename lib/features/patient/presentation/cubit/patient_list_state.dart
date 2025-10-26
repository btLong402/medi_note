part of 'patient_list_cubit.dart';

@freezed
abstract class PatientListState with _$PatientListState {
  const factory PatientListState({
    @Default([]) List<PatientEntity> patients,
    @Default(false) bool isLoading,
    @Default(false) bool isActionInProgress,
    String? errorMessage,
    int? lastCreatedPatientId,
  }) = _PatientListState;

  const PatientListState._();

  bool get hasError => errorMessage != null && errorMessage!.isNotEmpty;
}
