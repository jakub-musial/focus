import 'package:drift/drift.dart';
import 'package:myapp/core/constans/database_constants.dart';
import 'package:myapp/core/database/local_database.dart';
import 'package:myapp/core/types/focus_timer_type.dart';
import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:myapp/features/focus_session/data/models/focus_session_model.dart';
import 'package:myapp/features/focus_session/data/models/focus_session_settings_model.dart';

abstract class FocusSessionLocalDatasource {
  // FocusSession
  Future<void> addLocalFocusSession(
      {required FocusSessionModel focusSessionModel});
  Future<FocusSessionModel?> fetchLocalFocusSessionById(
      {required int focusSessionId});
  Future<List<FocusSessionModel>> fetchAllLocalFocusSessions();
  Future<List<FocusSessionModel?>> fetchFocusSessionsForTimeSpan(
      {required DateTime date, required TimeStampType timeSpan});
  Future<void> updateLocalFocusSession(
      {required FocusSessionModel updatedFocusSessionModel});

  // FocusSessionSettings
  Future<FocusSessionSettingsModel> fetchLocalFocusSessionSettings();
  Future<void> updateLocalFocusSessionSettings(
      {required FocusSessionSettingsModel updatedSettingsModel});
}

class FocusSessionDatasourceImpl implements FocusSessionLocalDatasource {
  final LocalDatabase _localDatabase;

  FocusSessionDatasourceImpl({required LocalDatabase localDatabase})
      : _localDatabase = localDatabase;

  // FocusSession
  @override
  Future<void> addLocalFocusSession(
      {required FocusSessionModel focusSessionModel}) async {
    try {
      await _localDatabase
          .into(_localDatabase.focusSessions)
          .insert(FocusSessionsCompanion(
            focusSessionId: Value(focusSessionModel.focusSessionId),
            timerType: Value(focusSessionModel.timerType),
            tagId: Value(focusSessionModel.tagId),
            taskId: Value(focusSessionModel.taskId),
            startTime: Value(focusSessionModel.startTime),
            endTime: Value(focusSessionModel.endTime),
            focusSeconds: Value(focusSessionModel.focusSeconds),
            breakSeconds: Value(focusSessionModel.breakSeconds),
            lastUpdated: Value(focusSessionModel.lastUpdated),
          ));
    } catch (e) {
      throw Exception("Error adding focus session: $e");
    }
  }

  @override
  Future<FocusSessionModel?> fetchLocalFocusSessionById(
      {required int focusSessionId}) async {
    try {
      final focusSessionData =
          await (_localDatabase.select(_localDatabase.focusSessions)
                ..where((focusSessions) =>
                    focusSessions.focusSessionId.equals(focusSessionId)))
              .getSingleOrNull();

      if (focusSessionData != null) {
        return FocusSessionModel(
          focusSessionId: focusSessionData.focusSessionId,
          timerType: focusSessionData.timerType,
          tagId: focusSessionData.tagId,
          taskId: focusSessionData.taskId,
          startTime: focusSessionData.startTime,
          endTime: focusSessionData.endTime,
          focusSeconds: focusSessionData.focusSeconds,
          breakSeconds: focusSessionData.breakSeconds,
          lastUpdated: focusSessionData.lastUpdated,
        );
      } else {
        return null;
      }
    } catch (e) {
      throw Exception("Error getting focus session: $e");
    }
  }

  @override
  Future<List<FocusSessionModel>> fetchAllLocalFocusSessions() async {
    try {
      final focusSessionData =
          await _localDatabase.select(_localDatabase.focusSessions).get();
      final List<FocusSessionModel> allFocusSessions = focusSessionData
          .map((row) => FocusSessionModel(
                focusSessionId: row.focusSessionId,
                timerType: row.timerType,
                tagId: row.tagId,
                taskId: row.taskId,
                startTime: row.startTime,
                endTime: row.endTime,
                focusSeconds: row.focusSeconds,
                breakSeconds: row.breakSeconds,
                lastUpdated: row.lastUpdated,
              ))
          .toList();

      return allFocusSessions;
    } catch (e) {
      throw Exception("Error getting focus sessions: $e");
    }
  }

  @override
  Future<List<FocusSessionModel?>> fetchFocusSessionsForTimeSpan(
      {required DateTime date, required TimeStampType timeSpan}) async {
    try {
      final query = _localDatabase.select(_localDatabase.focusSessions)
        ..where((focusSession) => focusSession.endTime.isNotNull());

      switch (timeSpan) {
        // DAY
        case TimeStampType.day:
          final startOfDay = DateTime(date.year, date.month, date.day);
          final endOfDay =
              DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
          query.where(
              (task) => task.endTime.isBetweenValues(startOfDay, endOfDay));
          break;
        // WEEK
        case TimeStampType.week:
          final startOfWeek = date.subtract(
              Duration(days: date.weekday - 1)); // always return monday
          final endOfWeek =
              startOfWeek.add(Duration(days: 6)); // always return sunday
          query.where(
              (task) => task.endTime.isBetweenValues(startOfWeek, endOfWeek));
          break;
        // MONTH
        case TimeStampType.month:
          final startOfMonth = DateTime(date.year, date.month, 1);
          final endOfMonth = DateTime(date.year, date.month + 1, 0);
          query.where(
              (task) => task.endTime.isBetweenValues(startOfMonth, endOfMonth));
          break;
        // YEAR
        case TimeStampType.year:
          final startOfYear = DateTime(date.year);
          final endOfYear = DateTime(date.year, 12, 31, 23, 59, 59, 999);
          query.where(
              (task) => task.endTime.isBetweenValues(startOfYear, endOfYear));
          break;
      }

      final completedTasksData = await query.get();
      final List<FocusSessionModel?> completedTasks = completedTasksData
          .map((row) => FocusSessionModel(
                focusSessionId: row.focusSessionId,
                timerType: row.timerType,
                tagId: row.tagId,
                taskId: row.taskId,
                startTime: row.startTime,
                endTime: row.endTime,
                focusSeconds: row.focusSeconds,
                breakSeconds: row.breakSeconds,
                lastUpdated: row.lastUpdated,
              ))
          .toList();
      return completedTasks;
    } catch (e) {
      throw Exception('Failed to fetch completed tasks for time span: $e');
    }
  }

  @override
  Future<void> updateLocalFocusSession(
      {required FocusSessionModel updatedFocusSessionModel}) async {
    try {
      await (_localDatabase.update(_localDatabase.focusSessions)
            ..where((focusSessions) => focusSessions.focusSessionId
                .equals(updatedFocusSessionModel.focusSessionId)))
          .write(FocusSessionsCompanion(
        tagId: Value(updatedFocusSessionModel.tagId),
        taskId: Value(updatedFocusSessionModel.taskId),
        lastUpdated: Value(updatedFocusSessionModel.lastUpdated),
      ));
    } catch (e) {
      throw Exception("Error updating focus session: $e");
    }
  }

  // FocusSessionSettings
  @override
  Future<FocusSessionSettingsModel> fetchLocalFocusSessionSettings() async {
    try {
      final focusSessionSettingsData =
          await (_localDatabase.select(_localDatabase.focusSessionSettings))
              .getSingleOrNull();

      if (focusSessionSettingsData != null) {
        return FocusSessionSettingsModel(
          id: focusSessionSettingsData.id,
          selectedTimerType: focusSessionSettingsData.timerType,
          countdownTime: focusSessionSettingsData.countdownTime,
          customCountdownTime: focusSessionSettingsData.customCountdownTime,
          selectedTagId: focusSessionSettingsData.lastSelectedTagId,
          selectedTaskId: focusSessionSettingsData.lastSelectedTaskId,
          lastUpdated: focusSessionSettingsData.lastUpdated,
        );
      } else {
        // Insert a default row if none exists
        await _localDatabase
            .into(_localDatabase.focusSessionSettings)
            .insertOnConflictUpdate(
              FocusSessionSettingsCompanion(
                id: const Value(1),
                timerType: Value(defaultTimerType),
                countdownTime: const Value(defaultCountdownTime),
                customCountdownTime: const Value.absent(),
                lastSelectedTagId: const Value.absent(),
                lastSelectedTaskId: const Value.absent(),
                lastUpdated: Value(DateTime.now()),
              ),
            );

        return FocusSessionSettingsModel(
          id: 1,
          selectedTimerType: FocusTimerType.countdown,
          countdownTime: 60,
          selectedTagId: 1,
          customCountdownTime: null,
          selectedTaskId: null,
          lastUpdated: DateTime.now(),
        );
      }
    } catch (e) {
      throw Exception("Error getting focus session settings: $e");
    }
  }

  @override
  Future<void> updateLocalFocusSessionSettings(
      {required FocusSessionSettingsModel updatedSettingsModel}) async {
    try {
      await (_localDatabase.update(_localDatabase.focusSessionSettings)
            ..where(
                (focusSessionSettings) => focusSessionSettings.id.equals(1)))
          .write(FocusSessionSettingsCompanion(
        timerType: Value(updatedSettingsModel.selectedTimerType),
        countdownTime: Value(updatedSettingsModel.countdownTime),
        lastSelectedTagId: Value(updatedSettingsModel.selectedTagId),
        lastSelectedTaskId: Value(updatedSettingsModel.selectedTaskId),
        lastUpdated: Value(updatedSettingsModel.lastUpdated),
      ));
    } catch (e) {
      throw Exception('Error updating focus session settings: $e');
    }
  }
}
