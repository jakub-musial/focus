import 'package:json_annotation/json_annotation.dart';
import 'package:myapp/core/mappers/entity_convertible.dart';
import 'package:myapp/core/types/focus_timer_type.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_settings_entity.dart';

part 'focus_session_settings_model.g.dart';

@JsonSerializable()
class FocusSessionSettingsModel
    with
        EntityConvertible<FocusSessionSettingsModel,
            FocusSessionSettingsEntity> {
  final int id;
  @JsonKey(name: 'selected_timer_type')
  final FocusTimerType selectedTimerType;
  @JsonKey(name: 'countdown_time')
  final int countdownTime;
  @JsonKey(name: 'custom_countdown_time')
  final int? customCountdownTime;
  @JsonKey(name: 'selected_tag_id')
  final int? selectedTagId;
  @JsonKey(name: 'selected_task_id')
  final int? selectedTaskId;
  @JsonKey(name: 'last_updated')
  final DateTime lastUpdated;

  FocusSessionSettingsModel({
    required this.id,
    required this.selectedTimerType,
    required this.countdownTime,
    this.customCountdownTime,
    required this.selectedTagId,
    this.selectedTaskId,
    required this.lastUpdated,
  });

  factory FocusSessionSettingsModel.fromJson(Map<String, dynamic> json) {
    return _$FocusSessionSettingsModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FocusSessionSettingsModelToJson(this);

  @override
  FocusSessionSettingsEntity toEntity() => FocusSessionSettingsEntity(
        id: id,
        selectedFocusTimerType: selectedTimerType,
        countdownTime: countdownTime,
        customCountdownTime: customCountdownTime,
        selectedTagId: selectedTagId,
        selectedTaskId: selectedTaskId,
        lastUpdated: lastUpdated,
      );

  @override
  factory FocusSessionSettingsModel.fromEntity(
          FocusSessionSettingsEntity entity) =>
      FocusSessionSettingsModel(
        id: entity.id,
        selectedTimerType: entity.selectedFocusTimerType,
        countdownTime: entity.countdownTime,
        customCountdownTime: entity.customCountdownTime,
        selectedTagId: entity.selectedTagId,
        selectedTaskId: entity.selectedTaskId,
        lastUpdated: entity.lastUpdated,
      );
}
