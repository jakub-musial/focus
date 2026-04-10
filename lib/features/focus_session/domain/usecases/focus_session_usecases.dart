import 'package:myapp/core/types/focus_timer_type.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_entity.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_settings_entity.dart';
import 'package:myapp/features/focus_session/domain/repositories/focus_session_repository.dart';

class FocusSessionUsecases {
  final FocusSessionRepository _focusSessionRepository;

  FocusSessionUsecases({required FocusSessionRepository focusSessionRepository})
      : _focusSessionRepository = focusSessionRepository;

  // FocusSessionEntity
  Future<void> addFocusSession({
    required FocusTimerType focusTimerType,
    int? tagId,
    int? taskId,
    required DateTime startTime,
    required DateTime endTime,
    required int focusSeconds,
    required int breakSeconds,
  }) async {
    try {
      final focusSession = FocusSessionEntity(
        focusSessionId: DateTime.now().millisecondsSinceEpoch,
        focusTimerType: focusTimerType,
        tagId: tagId,
        taskId: taskId,
        startTime: startTime,
        endTime: endTime,
        focusSeconds: focusSeconds,
        breakSeconds: breakSeconds,
        lastUpdated: DateTime.now(),
      );
      await _focusSessionRepository.addFocusSession(
          focusSessionEntity: focusSession);
    } catch (e) {
      throw Exception('Failed to add focus session: $e');
    }
  }

  Future<FocusSessionEntity?> fetchFocusSessionById(
      {required int focusSessionId}) async {
    return await _focusSessionRepository.fetchFocusSessionById(
        focusSessionId: focusSessionId);
  }

  Future<List<FocusSessionEntity>> fetchAllFocusSessions() async {
    return await _focusSessionRepository.fetchAllFocusSessions();
  }

  Future<void> updateFocusSession(
      {required FocusSessionEntity focusSession}) async {
    await _focusSessionRepository.updateFocusSession(
        updateFocusSessionEntity: focusSession);
  }

  // FocusSessionSettingsEntity
  Future<FocusSessionSettingsEntity> fetchFocusSessionSettings() async {
    return await _focusSessionRepository.fetchFocusSessionSettings();
  }

  Future<void> updateFocusSessionSettings({
    FocusTimerType? selectedTimerType,
    int? countdownTime,
    int? selectedTagId,
    int? selectedTaskId,
  }) async {
    try {
      final currentSettings = await fetchFocusSessionSettings();

      // Create a new FocusSessionSettingsEntity with the updated values
      final updatedSettings = currentSettings.copyWith(
        newSelectedFocusTimerType:
            selectedTimerType ?? currentSettings.selectedFocusTimerType,
        newCountdownTime: countdownTime ?? currentSettings.countdownTime,
        newSelectedTagId: selectedTagId ?? currentSettings.selectedTagId,
        newSelectedTaskId: selectedTaskId ?? currentSettings.selectedTaskId,
        lastUpdated: DateTime.now(),
      );

      await _focusSessionRepository.updateFocusSessionSettings(
          updatedSettingsEntity: updatedSettings);
    } catch (e) {
      throw Exception('Failed to update focus session settings: $e');
    }
  }
}
