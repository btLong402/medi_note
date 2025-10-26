import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/patient/domain/repositories/patient_repository.dart';

@lazySingleton
class WatchPatientsUseCase extends StreamUseCaseNoParams<List<PatientEntity>> {
  WatchPatientsUseCase(this._repository);

  final PatientRepository _repository;

  @override
  StreamResult<List<PatientEntity>> call() {
    return _repository.watchPatients();
  }
}
