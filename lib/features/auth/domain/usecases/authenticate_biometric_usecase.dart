import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class AuthenticateBiometricUseCase
    extends UseCase<bool, AuthenticateBiometricParams> {
  AuthenticateBiometricUseCase(this._repository);

  final AuthRepository _repository;

  @override
  FutureResult<bool> call(AuthenticateBiometricParams params) {
    return _repository.authenticateBiometric(reason: params.reason);
  }
}

class AuthenticateBiometricParams {
  AuthenticateBiometricParams({this.reason});

  final String? reason;
}
