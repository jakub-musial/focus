import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:myapp/features/auth/domain/repositories/auth_repository.dart';
import 'package:myapp/features/focus_session/data/datasources/focus_session_local_datasource.dart';
import 'package:myapp/features/focus_session/data/datasources/focus_session_remote_datasource.dart';
import 'package:myapp/features/focus_session/data/models/focus_session_model.dart';
import 'package:myapp/features/focus_session/data/models/focus_session_settings_model.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_entity.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_settings_entity.dart';
import 'package:myapp/features/focus_session/domain/repositories/focus_session_repository.dart';

class FocusSessionRepositoryImpl implements FocusSessionRepository {
  final FocusSessionLocalDatasource _focusSessionLocalDatasource;
  final FocusSessionRemoteDatasource _focusSessionRemoteDatasource;
  final AuthRepository _authRepository;

  FocusSessionRepositoryImpl(
      {required FocusSessionLocalDatasource focusSessionLocalDatasource,
      required FocusSessionRemoteDatasource focusSessionRemoteDatasource,
      required AuthRepository authRepository})
      : _focusSessionLocalDatasource = focusSessionLocalDatasource,
        _focusSessionRemoteDatasource = focusSessionRemoteDatasource,
        _authRepository = authRepository;

  @override
  Future<void> addFocusSession(
      {required FocusSessionEntity focusSessionEntity}) async {
    try {
      final focusSessionModel =
          FocusSessionModel.fromEntity(focusSessionEntity);

      // Local
      await _focusSessionLocalDatasource.addLocalFocusSession(
          focusSessionModel: focusSessionModel);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _focusSessionRemoteDatasource.addRemoteFocusSession(
            focusSessionModel: focusSessionModel, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception('Failed to add focus session: $e');
    }
  }

  @override
  Future<FocusSessionEntity?> fetchFocusSessionById(
      {required int focusSessionId}) async {
    try {
      final focusSessionModel =
          await _focusSessionLocalDatasource.fetchLocalFocusSessionById(
        focusSessionId: focusSessionId,
      );
      if (focusSessionModel != null) {
        return focusSessionModel.toEntity();
      } else {
        return null;
      }
    } catch (e) {
      throw Exception('Failed to fetch focus session: $e');
    }
  }

  @override
  Future<List<FocusSessionEntity>> fetchAllFocusSessions() async {
    try {
      final focusSessionModels =
          await _focusSessionLocalDatasource.fetchAllLocalFocusSessions();
      return focusSessionModels.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to fetch focus sessions: $e');
    }
  }

  @override
  Future<List<FocusSessionEntity?>> fetchFocusSessionsForTimeSpan(
      {required DateTime date, required TimeStampType timeSpan}) async {
    try {
      final focusSessionsModels = await _focusSessionLocalDatasource
          .fetchFocusSessionsForTimeSpan(date: date, timeSpan: timeSpan);
      final List<FocusSessionEntity?> focusSessions = focusSessionsModels
          .map((taskModel) => taskModel?.toEntity())
          .toList();
      return focusSessions;
    } catch (e) {
      throw Exception('Failed to fetch focus sessions for time span: $e');
    }
  }

  @override
  Future<void> updateFocusSession(
      {required FocusSessionEntity updateFocusSessionEntity}) async {
    try {
      final focusSessionModel =
          FocusSessionModel.fromEntity(updateFocusSessionEntity);

      // Local
      await _focusSessionLocalDatasource.updateLocalFocusSession(
          updatedFocusSessionModel: focusSessionModel);
      //Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _focusSessionRemoteDatasource.updateRemoteFocusSession(
            updatedFocusSessionModel: focusSessionModel,
            userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception('Failed to update focus session: $e');
    }
  }

  @override
  Future<FocusSessionSettingsEntity> fetchFocusSessionSettings() async {
    try {
      final model =
          await _focusSessionLocalDatasource.fetchLocalFocusSessionSettings();
      return model.toEntity();
    } catch (e) {
      throw Exception('Failed to fetch focus session settings: $e');
    }
  }

  @override
  Future<void> updateFocusSessionSettings(
      {required FocusSessionSettingsEntity updatedSettingsEntity}) async {
    try {
      final settingsModel =
          FocusSessionSettingsModel.fromEntity(updatedSettingsEntity);

      // Local
      await _focusSessionLocalDatasource.updateLocalFocusSessionSettings(
          updatedSettingsModel: settingsModel);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _focusSessionRemoteDatasource.updateRemoteFocusSessionSettings(
            updatedSettingsModel: settingsModel, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception('Failed to update focus session settings: $e');
    }
  }
}
