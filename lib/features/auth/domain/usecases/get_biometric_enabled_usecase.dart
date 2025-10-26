import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class GetBiometricEnabledUseCase extends UseCaseNoParams<bool> {
  GetBiometricEnabledUseCase(this._repository);

  final AuthRepository _repository;

  @override
  FutureResult<bool> call() {
    return _repository.isBiometricEnabled();
  }
}
