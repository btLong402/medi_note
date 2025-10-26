import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/task/domain/repositories/task_repository.dart';

@lazySingleton
class DeleteTaskUseCase extends UseCase<void, int> {
  DeleteTaskUseCase(this._repository);

  final TaskRepository _repository;

  @override
  FutureResult<void> call(int params) {
    return _repository.deleteTask(params);
  }
}
