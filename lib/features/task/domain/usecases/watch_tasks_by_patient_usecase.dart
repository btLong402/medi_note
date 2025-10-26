import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/task/domain/entities/task.dart';
import 'package:medi_note/features/task/domain/repositories/task_repository.dart';

@lazySingleton
class WatchTasksByPatientUseCase extends StreamUseCase<List<TaskEntity>, int> {
  WatchTasksByPatientUseCase(this._repository);

  final TaskRepository _repository;

  @override
  StreamResult<List<TaskEntity>> call(int params) {
    return _repository.watchTasksByPatient(params);
  }
}
