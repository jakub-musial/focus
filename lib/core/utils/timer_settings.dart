import 'package:myapp/core/types/focus_timer_type.dart';

class TimerSettings {
  static const Map<FocusTimerType, List<int>> focusTimeOptions = {
    FocusTimerType.countdown: [15, 30, 45, 60, 90, 120],
  };

  static List<int> getTimeOptions(dynamic timerType) {
    if (timerType is FocusTimerType) {
      return focusTimeOptions[timerType] ?? [];
    }
    return [];
  }
}
