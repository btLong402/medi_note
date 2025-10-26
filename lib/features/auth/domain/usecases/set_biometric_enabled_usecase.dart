import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class SetBiometricEnabledUseCase
    extends UseCase<void, SetBiometricEnabledParams> {
  SetBiometricEnabledUseCase(this._repository);

  final AuthRepository _repository;

  @override
  FutureResult<void> call(SetBiometricEnabledParams params) {
    return _repository.setBiometricEnabled(params.enabled);
  }
}

class SetBiometricEnabledParams {
  SetBiometricEnabledParams({required this.enabled});

  final bool enabled;
}
