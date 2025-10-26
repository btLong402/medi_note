import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/patient/domain/repositories/patient_repository.dart';

@lazySingleton
class GetPatientUseCase extends UseCase<PatientEntity?, int> {
  GetPatientUseCase(this._repository);

  final PatientRepository _repository;

  @override
  FutureResult<PatientEntity?> call(int params) {
    return _repository.findById(params);
  }
}
