import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class GetPinStatusUseCase extends UseCaseNoParams<bool> {
  GetPinStatusUseCase(this._repository);

  final AuthRepository _repository;

  @override
  FutureResult<bool> call() {
    return _repository.hasPin();
  }
}
