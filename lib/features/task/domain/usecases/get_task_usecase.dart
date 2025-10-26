import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/task/domain/entities/task.dart';
import 'package:medi_note/features/task/domain/repositories/task_repository.dart';

@lazySingleton
class GetTaskUseCase extends UseCase<TaskEntity?, int> {
  GetTaskUseCase(this._repository);

  final TaskRepository _repository;

  @override
  FutureResult<TaskEntity?> call(int params) {
    return _repository.findTaskById(params);
  }
}
