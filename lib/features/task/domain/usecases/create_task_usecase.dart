import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/task/domain/entities/task_form.dart';
import 'package:medi_note/features/task/domain/repositories/task_repository.dart';

@lazySingleton
class CreateTaskUseCase extends UseCase<int, TaskForm> {
  CreateTaskUseCase(this._repository);

  final TaskRepository _repository;

  @override
  FutureResult<int> call(TaskForm params) {
    return _repository.createTask(params);
  }
}
