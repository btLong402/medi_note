part of 'task_list_cubit.dart';

@freezed
abstract class TaskListState with _$TaskListState {
  const factory TaskListState({
    @Default([]) List<TaskEntity> tasks,
    @Default(false) bool isLoading,
    @Default(false) bool isActionInProgress,
    TaskStatus? filter,
    String? errorMessage,
    String? lastMessage,
    PatientEntity? patient,
  }) = _TaskListState;

  const TaskListState._();

  bool get hasError => errorMessage != null && errorMessage!.isNotEmpty;

  List<TaskEntity> get visibleTasks {
    if (filter == null) return tasks;
    return tasks.where((task) => task.status == filter).toList();
  }
}
