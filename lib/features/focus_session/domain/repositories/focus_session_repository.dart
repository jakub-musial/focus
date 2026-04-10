import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_entity.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_settings_entity.dart';

abstract class FocusSessionRepository {
  // FocusSessionEntity
  Future<void> addFocusSession(
      {required FocusSessionEntity focusSessionEntity});
  Future<FocusSessionEntity?> fetchFocusSessionById(
      {required int focusSessionId});
  Future<List<FocusSessionEntity>> fetchAllFocusSessions();
  Future<List<FocusSessionEntity?>> fetchFocusSessionsForTimeSpan(
      {required DateTime date, required TimeStampType timeSpan});
  Future<void> updateFocusSession(
      {required FocusSessionEntity updateFocusSessionEntity});

  // FocusSessionSettingsEntity
  Future<FocusSessionSettingsEntity> fetchFocusSessionSettings();
  Future<void> updateFocusSessionSettings(
      {required FocusSessionSettingsEntity updatedSettingsEntity});
}
