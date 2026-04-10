part of 'task_cubit.dart';

@immutable
sealed class TaskState {}

final class TaskInitial extends TaskState {}

final class TaskAdded extends TaskState {}

final class TaskUpdated extends TaskState {}

final class TaskDeleted extends TaskState {}

final class TaskLoadedById extends TaskState {
  final TaskEntity? task;

  TaskLoadedById(this.task);
}

final class TasksLoaded extends TaskState {
  final List<TaskEntity> tasks;

  TasksLoaded(this.tasks);
}

final class TaskError extends TaskState {
  final String message;

  TaskError(this.message);
}
