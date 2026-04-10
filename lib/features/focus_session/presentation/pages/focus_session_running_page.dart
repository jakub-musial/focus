import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/extensions/string_extensions.dart';
import 'package:myapp/core/types/focus_timer_type.dart';
import 'package:myapp/features/focus_session/presentation/cubits/focus_session_cubit.dart';
import 'package:myapp/features/focus_session/presentation/widgets/session_timer.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';
import 'package:myapp/features/tag/presentation/widgets/tag_chip.dart';
import 'package:myapp/shared/default_tag.dart';

class FocusSessionRunningPage extends StatefulWidget {
  const FocusSessionRunningPage({super.key});

  @override
  State<FocusSessionRunningPage> createState() =>
      _FocusSessionRunningPageState();
}

class _FocusSessionRunningPageState extends State<FocusSessionRunningPage> {
  final GlobalKey<SessionTimerState> _focusTimerKey =
      GlobalKey<SessionTimerState>();
  final GlobalKey<SessionTimerState> _breakTimerKey =
      GlobalKey<SessionTimerState>();
  final startTime = DateTime.now();

  bool _isFocusTimerRunning = true;
  bool _isBreakTimerRunning = false;

  @override
  void initState() {
    super.initState();
    context.read<TagCubit>().fetchTagsInOrder();
    context.read<FocusSessionCubit>().fetchFocusSessionSettings();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FocusSessionCubit, FocusSessionState>(
      builder: (context, focusSessionState) {
        if (focusSessionState is FocusSessionSettingsLoaded) {
          final settings = focusSessionState.settings;
          int durationInMinutes;

          switch (settings.selectedFocusTimerType) {
            case FocusTimerType.countdown:
              durationInMinutes = settings.countdownTime;
              break;
            case FocusTimerType.stopwatch:
              durationInMinutes = 0;
              break;
            default:
              durationInMinutes = 0;
          }

          return SafeArea(
            child: Scaffold(
              // APP BAR
              appBar: AppBar(
                title: Text(settings.selectedFocusTimerType
                    .toString()
                    .split('.')
                    .last
                    .capitalize()),
                centerTitle: true,
                automaticallyImplyLeading: false,
              ),

              // BODY
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // BREAK TIMER
                    SessionTimer(
                      key: _breakTimerKey,
                      timerFontSize: 24,
                      durationInMinutes: durationInMinutes,
                      isCountUp: true,
                    ),

                    // FOCUS TIMER
                    SessionTimer(
                      key: _focusTimerKey,
                      timerFontSize: 48,
                      durationInMinutes: durationInMinutes,
                      autoStart: true,
                      isCountUp: settings.selectedFocusTimerType ==
                              FocusTimerType.stopwatch
                          ? true
                          : false,
                      onTimerComplete: () {
                        if (settings.selectedFocusTimerType ==
                            FocusTimerType.countdown) {
                          context.read<FocusSessionCubit>().addFocusSession(
                                focusTimerType: settings.selectedFocusTimerType,
                                tagId: settings.selectedTagId,
                                taskId: settings.selectedTaskId,
                                startTime: startTime,
                                endTime: DateTime.now(),
                                focusSeconds: _focusTimerKey.currentState!
                                    .getElapsedTime(),
                                breakSeconds: _breakTimerKey.currentState!
                                    .getElapsedTime(),
                              );
                        }
                      },
                    ),
                    // TAG CHIP
                    BlocBuilder<TagCubit, TagState>(
                      builder: (context, tagState) {
                        if (tagState is TagsLoaded) {
                          final selectedTag = tagState.tags.firstWhere(
                            (tag) => tag.tagId == settings.selectedTagId,
                            orElse: () => defaultTag,
                          );
                          return TagChip(tag: selectedTag);
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),

                    // START-STOP ICON
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _isFocusTimerRunning = !_isFocusTimerRunning;
                          _isBreakTimerRunning = !_isBreakTimerRunning;
                          if (_isFocusTimerRunning) {
                            _focusTimerKey.currentState?.startTimer();
                            _breakTimerKey.currentState?.pauseTimer();
                          } else {
                            _focusTimerKey.currentState?.pauseTimer();
                            _breakTimerKey.currentState?.startTimer();
                          }
                        });
                      },
                      iconSize: 50,
                      icon: Icon(_isFocusTimerRunning
                          ? Icons.pause
                          : Icons.play_arrow),
                    ),

                    // END SESSION BUTTON
                    TextButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text('End Session?'),
                              content: const Text(
                                  'Are you sure you want to end the session?'),
                              actions: <Widget>[
                                OutlinedButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text('No'),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _isFocusTimerRunning = false;
                                      _isBreakTimerRunning = false;
                                      _focusTimerKey.currentState!.pauseTimer();
                                      _breakTimerKey.currentState!.pauseTimer();
                                    });

                                    context
                                        .read<FocusSessionCubit>()
                                        .addFocusSession(
                                          focusTimerType:
                                              settings.selectedFocusTimerType,
                                          tagId: settings.selectedTagId,
                                          taskId: settings.selectedTaskId,
                                          startTime: startTime,
                                          endTime: DateTime.now(),
                                          focusSeconds: _focusTimerKey
                                              .currentState!
                                              .getElapsedTime(),
                                          breakSeconds: _breakTimerKey
                                              .currentState!
                                              .getElapsedTime(),
                                        );

                                    Navigator.of(context)
                                        .pop(); // Dismiss dialog
                                    Navigator.pop(context); // Navigate back
                                  },
                                  child: const Text('End'),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: const Text('End Session'),
                    ),
                  ],
                ),
              ),
            ),
          );
        } else {
          context.read<TagCubit>().fetchTagsInOrder();
          context.read<FocusSessionCubit>().fetchFocusSessionSettings();
          return SizedBox.shrink();
        }
      },
    );
  }
}
