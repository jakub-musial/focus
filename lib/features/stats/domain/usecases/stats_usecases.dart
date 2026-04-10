import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_entity.dart';
import 'package:myapp/features/focus_session/domain/repositories/focus_session_repository.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';
import 'package:myapp/features/task/domain/repositories/task_repository.dart';

class StatsUsecases {
  final FocusSessionRepository _focusSessionRepository;
  final TaskRepository _taskRepository;

  StatsUsecases(
      {required FocusSessionRepository focusSessionRepository,
      required TaskRepository taskRepository})
      : _focusSessionRepository = focusSessionRepository,
        _taskRepository = taskRepository;

  Future<List<FocusSessionEntity?>> fetchFocusSessionsForTimeSpan({
    required DateTime date,
    required TimeStampType timeSpan,
  }) async {
    try {
      return await _focusSessionRepository.fetchFocusSessionsForTimeSpan(
          date: date, timeSpan: timeSpan);
    } catch (e) {
      throw Exception('Failed to fetch focus sessions for time span: $e');
    }
  }

  Future<List<TaskEntity?>> fetchCompletedTasksForTimeSpan({
    required DateTime date,
    TimeStampType timeSpan = TimeStampType.day,
  }) async {
    try {
      return await _taskRepository.fetchCompletedTasksForTimeSpan(
          date: date, timeSpan: timeSpan);
    } catch (e) {
      throw Exception('Failed to fetch focus sessions for time span: $e');
    }
  }
}
