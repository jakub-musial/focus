import 'package:myapp/core/types/focus_timer_type.dart';

class FocusSessionSettingsEntity {
  final int id;
  final FocusTimerType selectedFocusTimerType;
  final int countdownTime;
  final int? customCountdownTime;
  final int? selectedTagId;
  final int? selectedTaskId;
  final DateTime lastUpdated;

  FocusSessionSettingsEntity({
    required this.id,
    required this.selectedFocusTimerType,
    required this.countdownTime,
    required this.selectedTagId,
    this.customCountdownTime,
    this.selectedTaskId,
    required this.lastUpdated,
  });

  FocusSessionSettingsEntity copyWith({
    FocusTimerType? newSelectedFocusTimerType,
    int? newCountdownTime,
    int? newCustomCountdownTime,
    int? newSelectedTagId,
    int? newSelectedTaskId,
    required DateTime lastUpdated,
  }) {
    return FocusSessionSettingsEntity(
      id: id,
      selectedFocusTimerType:
          newSelectedFocusTimerType ?? selectedFocusTimerType,
      countdownTime: newCountdownTime ?? countdownTime,
      customCountdownTime: newCustomCountdownTime ?? customCountdownTime,
      selectedTagId: newSelectedTagId ?? selectedTagId,
      selectedTaskId: newSelectedTaskId ?? selectedTaskId,
      lastUpdated: lastUpdated,
    );
  }
}
