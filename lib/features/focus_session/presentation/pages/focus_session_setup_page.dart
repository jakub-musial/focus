import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/extensions/string_extensions.dart';
import 'package:myapp/core/types/focus_timer_type.dart';
import 'package:myapp/features/focus_session/presentation/cubits/focus_session_cubit.dart';
import 'package:myapp/features/focus_session/presentation/pages/focus_session_running_page.dart';
import 'package:myapp/features/focus_session/presentation/widgets/focus_session_bottom_sheet.dart';
import 'package:myapp/features/focus_session/presentation/widgets/my_drawer.dart';
import 'package:myapp/features/focus_session/presentation/widgets/session_timer.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';
import 'package:myapp/features/tag/presentation/widgets/tag_chip.dart';
import 'package:myapp/shared/default_tag.dart';

class FocusSessionSetupPage extends StatefulWidget {
  const FocusSessionSetupPage({super.key});

  @override
  State<FocusSessionSetupPage> createState() => _FocusSessionSetupPageState();
}

class _FocusSessionSetupPageState extends State<FocusSessionSetupPage> {
  @override
  void initState() {
    super.initState();
    context.read<TagCubit>().fetchTagsInOrder();
    context.read<FocusSessionCubit>().fetchFocusSessionSettings();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // APP BAR
        appBar: AppBar(
          title: const Text('Focus'),
          centerTitle: true,
          backgroundColor: Theme.of(context).primaryColor,
          actions: [
            IconButton(
              icon: const Icon(Icons.tune),
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => FocusSessionBottomSheet(),
              ),
            ),
          ],
        ),
        // DRAWER
        drawer: MyDrawer(),

        // BODY
        body: BlocBuilder<FocusSessionCubit, FocusSessionState>(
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

              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // TIMER TYPE
                    Text(
                      settings.selectedFocusTimerType
                          .toString()
                          .split('.')
                          .last
                          .capitalize(),
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(height: 16),

                    // TIMER
                    SessionTimer(
                      timerFontSize: 48,
                      durationInMinutes: durationInMinutes,
                    ),

                    const SizedBox(height: 25),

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

                    // START ICON
                    IconButton(
                      onPressed: () => Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  const FocusSessionRunningPage(),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            return child;
                          },
                          transitionDuration: Duration.zero,
                        ),
                      ),
                      iconSize: 50,
                      icon: Icon(Icons.play_arrow),
                    ),
                  ],
                ),
              );
            } else {
              context.read<TagCubit>().fetchTagsInOrder();
              context.read<FocusSessionCubit>().fetchFocusSessionSettings();
              return const CircularProgressIndicator();
            }
          },
        ),
      ),
    );
  }
}
