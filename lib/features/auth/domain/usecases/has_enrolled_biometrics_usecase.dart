import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class HasEnrolledBiometricsUseCase extends UseCaseNoParams<bool> {
  HasEnrolledBiometricsUseCase(this._repository);

  final AuthRepository _repository;

  @override
  FutureResult<bool> call() {
    return _repository.hasEnrolledBiometrics();
  }
}
