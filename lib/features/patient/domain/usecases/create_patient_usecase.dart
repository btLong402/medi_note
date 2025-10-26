import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/patient/domain/entities/patient_form.dart';
import 'package:medi_note/features/patient/domain/repositories/patient_repository.dart';

@lazySingleton
class CreatePatientUseCase extends UseCase<int, PatientForm> {
  CreatePatientUseCase(this._repository);

  final PatientRepository _repository;

  @override
  FutureResult<int> call(PatientForm params) {
    return _repository.createPatient(params);
  }
}
