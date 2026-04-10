part of 'stats_cubit.dart';

@immutable
sealed class StatsState {}

final class StatsInitial extends StatsState {}

final class FocusSessionsLoaded extends StatsState {
  final List<FocusSessionEntity?> focusSessions;

  FocusSessionsLoaded(this.focusSessions);
}

final class TasksLoaded extends StatsState {
  final List<TaskEntity?> tasks;

  TasksLoaded(this.tasks);
}

final class StatsError extends StatsState {
  final String message;

  StatsError(this.message);
}
