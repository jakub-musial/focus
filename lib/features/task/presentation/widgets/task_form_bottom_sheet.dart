import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_settings_entity.dart';
import 'package:myapp/features/focus_session/presentation/cubits/focus_session_cubit.dart';
import 'package:myapp/features/focus_session/presentation/widgets/settings_text_button.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';
import 'package:myapp/features/tag/presentation/widgets/tag_chip.dart';
import 'package:myapp/features/tag/presentation/widgets/tag_form_bottom_sheet.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';
import 'package:myapp/features/task/presentation/cubits/task_cubit.dart';
import 'package:myapp/shared/default_tag.dart';

class TaskFormBottomSheet extends StatefulWidget {
  final TaskEntity? task;

  const TaskFormBottomSheet({super.key, this.task});

  @override
  State<TaskFormBottomSheet> createState() => _TaskFormBottomSheetState();
}

class _TaskFormBottomSheetState extends State<TaskFormBottomSheet> {
  final _taskNameTextController = TextEditingController();
  final _descriptionTextController = TextEditingController();
  int? _selectedTagId;
  bool _isSaveButtonEnabled = false;
  bool _isTaskCompleted = false;

  String? _previousTaskName;
  String? _previousDescription;
  int? _previousTagId;
  bool? _previousIsCompleted;

  late FocusSessionSettingsEntity focusSessionSettings;

  @override
  void initState() {
    super.initState();

    context.read<FocusSessionCubit>().fetchFocusSessionSettings();

    _taskNameTextController.text = widget.task?.taskName ?? '';
    _previousTaskName = _taskNameTextController.text;

    _descriptionTextController.text = widget.task?.description ?? '';
    _previousDescription = _descriptionTextController.text;

    _selectedTagId = widget.task?.tagId;
    _previousTagId = _selectedTagId;

    _isTaskCompleted = widget.task?.completedAt != null ? true : false;
    _previousIsCompleted = _isTaskCompleted;

    _taskNameTextController.addListener(_updateSaveButtonState);
    _descriptionTextController.addListener(_updateSaveButtonState);
  }

  @override
  void dispose() {
    _taskNameTextController.dispose();
    _descriptionTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskCubit, TaskState>(
      listener: (context, taskState) {
        if (taskState is TaskAdded || taskState is TaskUpdated) {
          Navigator.pop(context);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10.0),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top section of sheet
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Cancel button
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),

                    // Save button
                    TextButton(
                      onPressed: _isSaveButtonEnabled
                          ? () {
                              // Trim whitespace
                              final trimmedTaskName =
                                  _taskNameTextController.text.trim();
                              _taskNameTextController.text = trimmedTaskName;
                              final trimmedDescription =
                                  _descriptionTextController.text.trim();
                              _descriptionTextController.text =
                                  trimmedDescription;

                              if (widget.task == null) {
                                context.read<TaskCubit>().addTask(
                                      taskName: trimmedTaskName,
                                      description: trimmedDescription,
                                      tagId: _selectedTagId,
                                      isCompleted: _isTaskCompleted,
                                    );
                              } else {
                                context.read<TaskCubit>().updateTask(
                                      taskId: widget.task!.taskId,
                                      taskName: trimmedTaskName,
                                      description: trimmedDescription,
                                      tagId: _selectedTagId,
                                      isCompleted: _isTaskCompleted,
                                    );
                              }
                            }
                          : null, // Disable button if not enabled
                      style: TextButton.styleFrom(
                        foregroundColor:
                            _isSaveButtonEnabled ? Colors.blue : Colors.grey,
                      ),
                      child: const Text('Save'),
                    )
                  ],
                ),

                // Text Field for Task Name
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: 40,
                    child: TextField(
                      controller: _taskNameTextController,
                      autofocus: widget.task == null ? true : false,
                      inputFormatters: [LengthLimitingTextInputFormatter(64)],
                      decoration: const InputDecoration(
                        hintText: 'Task Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(25.0)),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 15.0),
                      ),
                    ),
                  ),
                ),

                // Text Field for Description
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    child: TextField(
                      controller: _descriptionTextController,
                      minLines: 3,
                      maxLines: null,
                      keyboardType: TextInputType.multiline,
                      inputFormatters: [LengthLimitingTextInputFormatter(255)],
                      decoration: const InputDecoration(
                        hintText: 'Description',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(25.0)),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 15.0),
                      ),
                    ),
                  ),
                ),

                const Divider(height: 1, thickness: 1),

                // Tag selection
                _buildTagTile(),

                const Divider(height: 1, thickness: 1),

                // Task Completed checkbox
                CheckboxListTile(
                  title: const Text('Completed'),
                  value: _isTaskCompleted,
                  onChanged: (value) {
                    setState(() {
                      _isTaskCompleted = value!;
                      _updateSaveButtonState();
                    });
                  },
                ),

                // Delete button
                if (widget.task != null)
                  Center(
                    child: TextButton.icon(
                      onPressed: () {
                        _showDeleteTaskDialog(context);
                      },
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                        size: 24,
                      ),
                      label: const Text(
                        'Delete',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteTaskDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text("Are you sure you want to delete this task?"),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey), // Add border
                  ),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    context
                        .read<TaskCubit>()
                        .deleteTask(taskId: widget.task!.taskId);
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Delete"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _updateSaveButtonState() {
    setState(() {
      _isSaveButtonEnabled = widget.task == null
          // Adding new task
          ? (_taskNameTextController.text.isNotEmpty)
          // Editing exisitng task
          : (_taskNameTextController.text != _previousTaskName ||
              _descriptionTextController.text != _previousDescription ||
              _selectedTagId != _previousTagId ||
              _isTaskCompleted != _previousIsCompleted);
    });
  }

  Widget _buildTagTile() {
    return BlocBuilder<FocusSessionCubit, FocusSessionState>(
      builder: (context, focusSessionState) {
        if (focusSessionState is FocusSessionSettingsLoaded) {
          focusSessionSettings = focusSessionState.settings;

          return BlocBuilder<TagCubit, TagState>(
            builder: (context, tagState) {
              context.read<TagCubit>().fetchTagsInOrder();

              TagEntity currentTag = defaultTag; // Initialize with defaultTag

              if (tagState is TagsLoaded) {
                final allTags = tagState.tags;
                // Find the current tag based on focusSessionSettings
                currentTag = allTags.firstWhere(
                  (tag) => tag.tagId == focusSessionSettings.selectedTagId,
                  orElse: () => defaultTag,
                );
                _selectedTagId = currentTag.tagId;
              } else if (tagState is TagError) {
                return const Center(child: Text('Error loading tags'));
              }

              return SettingsTextButton(
                label: 'Tag',
                widget: TagChip(tag: currentTag),
                onPressed: () => _showTagSelectionBottomSheet(),
              );
            },
          );
        } else {
          return const SizedBox.shrink();
        }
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
                          _selectedTagId = tag.tagId;
                          _updateSaveButtonState();

                          if (mounted) Navigator.pop(context);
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
}
