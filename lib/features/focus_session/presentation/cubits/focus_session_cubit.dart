import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:myapp/core/types/focus_timer_type.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_settings_entity.dart';
import 'package:myapp/features/focus_session/domain/usecases/focus_session_usecases.dart';

part 'focus_session_state.dart';

class FocusSessionCubit extends Cubit<FocusSessionState> {
  final FocusSessionUsecases _focusSessionUsecases;

  FocusSessionCubit({required FocusSessionUsecases focusSessionUsecases})
      : _focusSessionUsecases = focusSessionUsecases,
        super(FocusSessionInitial());

  Future<void> fetchFocusSessionSettings() async {
    try {
      final settings = await _focusSessionUsecases.fetchFocusSessionSettings();
      emit(FocusSessionSettingsLoaded(settings));
    } catch (e) {
      emit(FocusSessionSettingsError(
          "Failed to fetch focus session settings: $e"));
    }
  }

  Future<void> updateFocusSessionSettings({
    FocusTimerType? selectedTimerType,
    int? countdownTime,
    int? selectedTagId,
    int? selectedTaskId,
  }) async {
    try {
      await _focusSessionUsecases.updateFocusSessionSettings(
        selectedTimerType: selectedTimerType,
        countdownTime: countdownTime,
        selectedTagId: selectedTagId,
        selectedTaskId: selectedTaskId,
      );
      await fetchFocusSessionSettings();
    } catch (e) {
      throw Exception("Failed to update focus session settings: $e");
    }
  }

  // SESSION RELATED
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
      await _focusSessionUsecases.addFocusSession(
        focusTimerType: focusTimerType,
        tagId: tagId,
        taskId: taskId,
        startTime: startTime,
        endTime: endTime,
        focusSeconds: focusSeconds,
        breakSeconds: breakSeconds,
      );
    } catch (e) {
      emit(FocusSessionError("Failed to add focus session: $e"));
    }
  }
}
