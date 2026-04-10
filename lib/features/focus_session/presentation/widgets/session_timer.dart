import 'dart:async';
import 'package:flutter/material.dart';

class SessionTimer extends StatefulWidget {
  final int timerFontSize;
  final int durationInMinutes;
  final bool isCountUp;
  final bool autoStart;
  final void Function()? onTimerComplete;

  const SessionTimer({
    super.key,
    required this.timerFontSize,
    required this.durationInMinutes,
    this.isCountUp = false,
    this.autoStart = false,
    this.onTimerComplete,
  });

  @override
  State<SessionTimer> createState() => SessionTimerState();
}

class SessionTimerState extends State<SessionTimer> {
  late int elapsedSeconds;
  late int remainingTimeInSeconds;
  Timer? _timer;
  bool isRunning = false;

  @override
  void initState() {
    super.initState();
    remainingTimeInSeconds = widget.durationInMinutes * 60;
    elapsedSeconds = 0;

    if (widget.autoStart) {
      startTimer();
    }
  }

  @override
  void didUpdateWidget(SessionTimer oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Check if durationInMinutes has changed
    if (oldWidget.durationInMinutes != widget.durationInMinutes) {
      setState(() {
        remainingTimeInSeconds =
            widget.durationInMinutes * 60; // Update remaining time
      });
    }
  }

  void startTimer() {
    if (_timer != null) _timer!.cancel();

    setState(() => isRunning = true);

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (widget.isCountUp) {
        // Count-up logic
        setState(() => elapsedSeconds++);
      } else {
        // Countdown logic
        if (remainingTimeInSeconds <= 0) {
          timer.cancel();
          setState(() => isRunning = false);
          if (widget.onTimerComplete != null) widget.onTimerComplete!();
        } else {
          setState(() => remainingTimeInSeconds--);
        }
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    setState(() => isRunning = false);
  }

  void resetTimer() {
    _timer?.cancel();
    setState(() {
      isRunning = false;
      remainingTimeInSeconds = widget.durationInMinutes * 60;
      elapsedSeconds = 0;
    });
  }

  int getElapsedTime() {
    return widget.isCountUp
        ? elapsedSeconds
        : (widget.durationInMinutes * 60) - remainingTimeInSeconds;
  }

  String _formatTime(int totalSeconds) {
    if (totalSeconds <= 0) return '00:00';

    final duration = Duration(seconds: totalSeconds);

    if (totalSeconds > 7200) {
      // Show hours if >= 120 minutes
      return [
        duration.inHours,
        duration.inMinutes.remainder(60),
        duration.inSeconds.remainder(60)
      ].map((seg) => seg.toString().padLeft(2, '0')).join(':');
    } else {
      return [duration.inMinutes, duration.inSeconds.remainder(60)]
          .map((seg) => seg.toString().padLeft(2, '0'))
          .join(':');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayTime =
        widget.isCountUp ? elapsedSeconds : remainingTimeInSeconds;

    return Text(
      _formatTime(displayTime),
      style: TextStyle(
          fontSize: widget.timerFontSize.toDouble(),
          fontWeight: FontWeight.bold),
    );
  }
}
