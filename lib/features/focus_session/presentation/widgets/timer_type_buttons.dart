import 'package:flutter/material.dart';
import 'package:myapp/core/types/focus_timer_type.dart';

class TimerTypeButtons extends StatelessWidget {
  final FocusTimerType selectedTimerType;

  const TimerTypeButtons({
    super.key,
    required this.selectedTimerType,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Countdown Timer
          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: selectedTimerType == FocusTimerType.countdown
                    ? Colors.blue
                    : Colors.transparent,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    bottomLeft: Radius.circular(20.0),
                  ),
                ),
              ),
              child: const Icon(Icons.hourglass_top),
            ),
          ),

          // Infinite Timer
          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: selectedTimerType == FocusTimerType.stopwatch
                    ? Colors.blue
                    : Colors.transparent,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20.0),
                    bottomRight: Radius.circular(20.0),
                  ),
                ),
              ),
              child: const Icon(Icons.timer),
            ),
          ),
        ],
      ),
    );
  }
}
