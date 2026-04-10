import 'package:myapp/core/mappers/entity_convertible.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:myapp/core/types/focus_timer_type.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_entity.dart';

part 'focus_session_model.g.dart';

@JsonSerializable()
class FocusSessionModel
    with EntityConvertible<FocusSessionModel, FocusSessionEntity> {
  @JsonKey(name: 'focus_session_id')
  final int focusSessionId;
  @JsonKey(name: 'timer_type')
  final FocusTimerType timerType;
  @JsonKey(name: 'tag_id')
  final int? tagId;
  @JsonKey(name: 'task_id')
  final int? taskId;
  @JsonKey(name: 'start_time')
  final DateTime startTime;
  @JsonKey(name: 'end_time')
  final DateTime endTime;
  @JsonKey(name: 'focus_seconds')
  final int focusSeconds;
  @JsonKey(name: 'break_seconds')
  final int breakSeconds;
  @JsonKey(name: 'last_updated')
  final DateTime lastUpdated;

  FocusSessionModel({
    required this.focusSessionId,
    required this.timerType,
    required this.tagId,
    this.taskId,
    required this.startTime,
    required this.endTime,
    required this.focusSeconds,
    required this.breakSeconds,
    required this.lastUpdated,
  });

  factory FocusSessionModel.fromJson(Map<String, dynamic> json) {
    return _$FocusSessionModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FocusSessionModelToJson(this);

  @override
  FocusSessionEntity toEntity() => FocusSessionEntity(
        focusSessionId: focusSessionId,
        focusTimerType: timerType,
        tagId: tagId,
        startTime: startTime,
        endTime: endTime,
        focusSeconds: focusSeconds,
        breakSeconds: breakSeconds,
        lastUpdated: lastUpdated,
      );

  @override
  factory FocusSessionModel.fromEntity(FocusSessionEntity entity) =>
      FocusSessionModel(
        focusSessionId: entity.focusSessionId,
        timerType: entity.focusTimerType,
        tagId: entity.tagId,
        taskId: entity.taskId,
        startTime: entity.startTime,
        endTime: entity.endTime,
        focusSeconds: entity.focusSeconds,
        breakSeconds: entity.breakSeconds,
        lastUpdated: entity.lastUpdated,
      );
}
