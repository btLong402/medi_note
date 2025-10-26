import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class SavePinUseCase extends UseCase<void, SavePinParams> {
  SavePinUseCase(this._repository);

  final AuthRepository _repository;

  @override
  FutureResult<void> call(SavePinParams params) {
    return _repository.savePin(params.pin);
  }
}

class SavePinParams {
  SavePinParams({required this.pin});

  final String pin;
}
