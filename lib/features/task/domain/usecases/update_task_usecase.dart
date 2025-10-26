import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/task/domain/entities/task.dart';
import 'package:medi_note/features/task/domain/repositories/task_repository.dart';

@lazySingleton
class UpdateTaskUseCase extends UseCase<bool, TaskEntity> {
  UpdateTaskUseCase(this._repository);

  final TaskRepository _repository;

  @override
  FutureResult<bool> call(TaskEntity params) {
    return _repository.updateTask(params);
  }
}
