import 'package:myapp/core/types/focus_timer_type.dart';

class FocusSessionEntity {
  final int focusSessionId;
  final FocusTimerType focusTimerType;
  final int? tagId;
  final int? taskId;
  final DateTime startTime;
  final DateTime endTime;
  final int focusSeconds;
  final int breakSeconds;
  final DateTime lastUpdated;

  FocusSessionEntity({
    required this.focusSessionId,
    required this.focusTimerType,
    required this.tagId,
    this.taskId,
    required this.startTime,
    required this.endTime,
    required this.focusSeconds,
    required this.breakSeconds,
    required this.lastUpdated,
  });

  FocusSessionEntity copyWith({
    int? tagId,
    int? taskId,
    required DateTime lastUpdated,
  }) {
    return FocusSessionEntity(
      focusSessionId: focusSessionId,
      focusTimerType: focusTimerType,
      tagId: tagId ?? this.tagId,
      taskId: taskId ?? this.taskId,
      startTime: startTime,
      endTime: endTime,
      focusSeconds: focusSeconds,
      breakSeconds: breakSeconds,
      lastUpdated: lastUpdated,
    );
  }
}
