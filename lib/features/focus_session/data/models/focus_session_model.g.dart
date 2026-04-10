// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FocusSessionModel _$FocusSessionModelFromJson(Map<String, dynamic> json) =>
    FocusSessionModel(
      focusSessionId: (json['focus_session_id'] as num).toInt(),
      timerType: $enumDecode(_$FocusTimerTypeEnumMap, json['timer_type']),
      tagId: (json['tag_id'] as num?)?.toInt(),
      taskId: (json['task_id'] as num?)?.toInt(),
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      focusSeconds: (json['focus_seconds'] as num).toInt(),
      breakSeconds: (json['break_seconds'] as num).toInt(),
      lastUpdated: DateTime.parse(json['last_updated'] as String),
    );

Map<String, dynamic> _$FocusSessionModelToJson(FocusSessionModel instance) =>
    <String, dynamic>{
      'focus_session_id': instance.focusSessionId,
      'timer_type': _$FocusTimerTypeEnumMap[instance.timerType]!,
      'tag_id': instance.tagId,
      'task_id': instance.taskId,
      'start_time': instance.startTime.toIso8601String(),
      'end_time': instance.endTime.toIso8601String(),
      'focus_seconds': instance.focusSeconds,
      'break_seconds': instance.breakSeconds,
      'last_updated': instance.lastUpdated.toIso8601String(),
    };

const _$FocusTimerTypeEnumMap = {
  FocusTimerType.countdown: 'countdown',
  FocusTimerType.stopwatch: 'stopwatch',
};
