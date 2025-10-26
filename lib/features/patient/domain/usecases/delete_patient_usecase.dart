import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/patient/domain/repositories/patient_repository.dart';

@lazySingleton
class DeletePatientUseCase extends UseCase<void, int> {
  DeletePatientUseCase(this._repository);

  final PatientRepository _repository;

  @override
  FutureResult<void> call(int params) {
    return _repository.deletePatient(params);
  }
}
