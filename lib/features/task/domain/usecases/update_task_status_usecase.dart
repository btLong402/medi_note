import 'package:injectable/injectable.dart';

import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';
import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/task/domain/repositories/task_repository.dart';

class UpdateTaskStatusParams {
  const UpdateTaskStatusParams({
    required this.id,
    required this.status,
    this.reminderAt,
    this.repeatInterval,
  });

  final int id;
  final TaskStatus status;
  final DateTime? reminderAt;
  final TaskRepeatInterval? repeatInterval;
}

@lazySingleton
class UpdateTaskStatusUseCase extends UseCase<void, UpdateTaskStatusParams> {
  UpdateTaskStatusUseCase(this._repository);

  final TaskRepository _repository;

  @override
  FutureResult<void> call(UpdateTaskStatusParams params) {
    return _repository.updateTaskStatus(
      params.id,
      status: params.status,
      reminderAt: params.reminderAt,
      repeatInterval: params.repeatInterval,
    );
  }
}
