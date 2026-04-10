import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/extensions/string_extensions.dart';
import 'package:myapp/core/types/focus_timer_type.dart';
import 'package:myapp/core/utils/timer_settings.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_settings_entity.dart';
import 'package:myapp/features/focus_session/presentation/cubits/focus_session_cubit.dart';
import 'package:myapp/features/focus_session/presentation/widgets/settings_text_button.dart';
import 'package:myapp/features/focus_session/presentation/widgets/settings_tile.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';
import 'package:myapp/features/tag/presentation/widgets/tag_chip.dart';
import 'package:myapp/features/tag/presentation/widgets/tag_form_bottom_sheet.dart';
import 'package:myapp/shared/default_tag.dart';

class FocusSessionBottomSheet extends StatefulWidget {
  const FocusSessionBottomSheet({super.key});

  @override
  State<FocusSessionBottomSheet> createState() =>
      _FocusSessionBottomSheetState();
}

class _FocusSessionBottomSheetState extends State<FocusSessionBottomSheet> {
  late FocusSessionSettingsEntity focusSessionSettings;

  @override
  void initState() {
    super.initState();
    context.read<FocusSessionCubit>().fetchFocusSessionSettings();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FocusSessionCubit, FocusSessionState>(
      buildWhen: (previous, current) => current is FocusSessionSettingsLoaded,
      builder: (context, settingsState) {
        if (settingsState is FocusSessionSettingsLoaded) {
          focusSessionSettings = settingsState.settings;
          return _buildSettingsContent();
        } else if (settingsState is FocusSessionSettingsError) {
          return Center(child: Text(settingsState.errorMessage));
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildSettingsContent() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTimerTypeTile(),
          const Divider(height: 1, thickness: 1),
          if (focusSessionSettings.selectedFocusTimerType ==
              FocusTimerType.countdown)
            ..._buildCountdownSettings(),
          const Divider(height: 1, thickness: 1),
          _buildTagTile(),
        ],
      ),
    );
  }

  Widget _buildTimerTypeTile() {
    return SettingsTextButton(
      label: 'Timer Type',
      value: focusSessionSettings.selectedFocusTimerType.name.capitalize(),
      onPressed: () => _showTimerTypeBottomSheet(),
    );
  }

  Widget _buildTagTile() {
    context.read<TagCubit>().fetchTagsInOrder();

    return BlocBuilder<TagCubit, TagState>(
      builder: (context, tagState) {
        if (tagState is TagsLoaded) {
          final allTags = tagState.tags;
          final currentTag = allTags.firstWhere(
            (tag) => tag.tagId == focusSessionSettings.selectedTagId,
            orElse: () => defaultTag,
          );
          return SettingsTextButton(
            label: 'Tag',
            widget: TagChip(tag: currentTag),
            onPressed: () => _showTagSelectionBottomSheet(),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  void _showTimerTypeBottomSheet() {
    _showBottomSheet(
      title: 'Timer Type',
      options: FocusTimerType.values.map((e) => e.name.capitalize()).toList(),
      selectedOption:
          focusSessionSettings.selectedFocusTimerType.name.capitalize(),
      onOptionSelected: (selected) {
        final timerType = FocusTimerType.values.firstWhere(
          (type) => type.name.capitalize() == selected,
        );
        context
            .read<FocusSessionCubit>()
            .updateFocusSessionSettings(selectedTimerType: timerType);
      },
    );
  }

  void _showTagSelectionBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return BlocBuilder<TagCubit, TagState>(
          builder: (context, tagState) {
            final Widget content;

            if (tagState is TagsLoaded) {
              final tags = tagState.tags;

              if (tags.isEmpty) {
                content = Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "No tags available",
                        style: TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Tap the button on the upper right corner to add tags",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                );
              } else {
                content = Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: tags.length,
                    itemBuilder: (context, index) {
                      final tag = tags[index];
                      return ListTile(
                        leading: CircleAvatar(
                          radius: 10,
                          backgroundColor: tag.color,
                        ),
                        title: Text(tag.name),
                        trailing:
                            tag.tagId == focusSessionSettings.selectedTagId
                                ? const Icon(Icons.check, color: Colors.blue)
                                : null,
                        onTap: () {
                          context
                              .read<FocusSessionCubit>()
                              .updateFocusSessionSettings(
                                selectedTagId: tag.tagId,
                              );
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                );
              }
            } else {
              content = const SizedBox.shrink();
            }

            return Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        'Tags',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (context) => TagFormBottomSheet(),
                          );
                        },
                        child: const Text('Add'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  content,
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showBottomSheet({
    required String title,
    required List<String> options,
    required String selectedOption,
    required Function(String) onOptionSelected,
    Widget? footer,
  }) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            // Scrollable list of options
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  return ListTile(
                    title: Text(option),
                    trailing: option == selectedOption
                        ? const Icon(Icons.check, color: Colors.blue)
                        : null,
                    onTap: () {
                      onOptionSelected(option);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
            if (footer != null) const Divider(height: 1, thickness: 1),
            if (footer != null) footer,
            // const SizedBox(height: 8.0)
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCountdownSettings() {
    return [
      _buildTimeSettingTile(
        FocusTimerType.countdown,
        focusSessionSettings.countdownTime,
      ),
    ];
  }

  Widget _buildTimeSettingTile(dynamic timerType, int value) {
    final String label;

    switch (timerType) {
      case FocusTimerType.countdown:
        label = 'Duration';
        break;
      default:
        label = '';
    }
    return SettingsTextButton(
      label: '$label:',
      value: '$value minutes',
      onPressed: () => _showTimeSelectionBottomSheet(timerType),
    );
  }

  void _showTimeSelectionBottomSheet(dynamic timerType) {
    final options = TimerSettings.getTimeOptions(timerType);
    final title = timerType is FocusTimerType
        ? timerType.toString().split('.').last.capitalize()
        : '';
    _showBottomSheet(
        title: title,
        options: options.map((e) => '$e minutes').toList(),
        selectedOption: '${_getTimeForSetting(timerType)} minutes',
        onOptionSelected: (selected) {
          final value = int.parse(selected.split(' ').first);
          _updateTimeSetting(timerType, value);
        },
        footer: SettingsTile(
          label: 'Custom',
          value: const Text(''),
          onTap: () {},
        ));
  }

  int _getTimeForSetting(dynamic timerType) {
    if (timerType is FocusTimerType) {
      switch (timerType) {
        case FocusTimerType.countdown:
          return focusSessionSettings.countdownTime;
        default:
          return 0;
      }
    }
    return 0;
  }

  void _updateTimeSetting(dynamic timerType, int value) {
    final cubit = context.read<FocusSessionCubit>();
    if (timerType is FocusTimerType) {
      switch (timerType) {
        case FocusTimerType.countdown:
          cubit.updateFocusSessionSettings(countdownTime: value);
          break;
        default:
          break;
      }
    }
  }
}
