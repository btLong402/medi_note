import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class ClearPinUseCase extends UseCaseNoParams<void> {
  ClearPinUseCase(this._repository);

  final AuthRepository _repository;

  @override
  FutureResult<void> call() {
    return _repository.clearPin();
  }
}
