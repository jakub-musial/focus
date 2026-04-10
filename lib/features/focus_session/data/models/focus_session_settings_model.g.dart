// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_session_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FocusSessionSettingsModel _$FocusSessionSettingsModelFromJson(
        Map<String, dynamic> json) =>
    FocusSessionSettingsModel(
      id: (json['id'] as num).toInt(),
      selectedTimerType:
          $enumDecode(_$FocusTimerTypeEnumMap, json['selected_timer_type']),
      countdownTime: (json['countdown_time'] as num).toInt(),
      customCountdownTime: (json['custom_countdown_time'] as num?)?.toInt(),
      selectedTagId: (json['selected_tag_id'] as num?)?.toInt(),
      selectedTaskId: (json['selected_task_id'] as num?)?.toInt(),
      lastUpdated: DateTime.parse(json['last_updated'] as String),
    );

Map<String, dynamic> _$FocusSessionSettingsModelToJson(
        FocusSessionSettingsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'selected_timer_type':
          _$FocusTimerTypeEnumMap[instance.selectedTimerType]!,
      'countdown_time': instance.countdownTime,
      'custom_countdown_time': instance.customCountdownTime,
      'selected_tag_id': instance.selectedTagId,
      'selected_task_id': instance.selectedTaskId,
      'last_updated': instance.lastUpdated.toIso8601String(),
    };

const _$FocusTimerTypeEnumMap = {
  FocusTimerType.countdown: 'countdown',
  FocusTimerType.stopwatch: 'stopwatch',
};
