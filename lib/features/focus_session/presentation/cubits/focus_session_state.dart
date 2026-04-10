part of 'focus_session_cubit.dart';

@immutable
sealed class FocusSessionState {
  final FocusTimerType selectedTimerType;

  const FocusSessionState({this.selectedTimerType = FocusTimerType.countdown});
}

final class FocusSessionInitial extends FocusSessionState {}

// SESSION SETTINGS STATES
final class FocusSessionSettingsLoaded extends FocusSessionState {
  final FocusSessionSettingsEntity settings;

  const FocusSessionSettingsLoaded(this.settings);
}

final class FocusSessionSettingsError extends FocusSessionState {
  final String errorMessage;

  const FocusSessionSettingsError(this.errorMessage);
}

final class FocusSessionError extends FocusSessionState {
  final String errorMessage;

  const FocusSessionError(this.errorMessage);
}
