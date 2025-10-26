import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class VerifyPinUseCase extends UseCase<bool, VerifyPinParams> {
  VerifyPinUseCase(this._repository);

  final AuthRepository _repository;

  @override
  FutureResult<bool> call(VerifyPinParams params) {
    return _repository.verifyPin(params.pin);
  }
}

class VerifyPinParams {
  VerifyPinParams({required this.pin});

  final String pin;
}
