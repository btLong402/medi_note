import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/patient/domain/repositories/patient_repository.dart';

class ArchivePatientParams {
  const ArchivePatientParams({required this.id, required this.archived});

  final int id;
  final bool archived;
}

@lazySingleton
class ArchivePatientUseCase extends UseCase<void, ArchivePatientParams> {
  ArchivePatientUseCase(this._repository);

  final PatientRepository _repository;

  @override
  FutureResult<void> call(ArchivePatientParams params) {
    return _repository.archivePatient(params.id, archived: params.archived);
  }
}
