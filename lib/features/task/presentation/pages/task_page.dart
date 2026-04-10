import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:myapp/features/task/presentation/cubits/task_cubit.dart';
import 'package:myapp/features/task/presentation/widgets/task_form_bottom_sheet.dart';
import 'package:myapp/features/task/presentation/widgets/task_tile.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  @override
  void initState() {
    super.initState();
    context
        .read<TaskCubit>()
        .fetchUncompletedTasksInOrder(); // Load tasks on initialization
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: Center(child: const Text('Tasks')),
          backgroundColor: Theme.of(context).primaryColor,
          actions: [
            TextButton(
              child: Text(
                'Add',
                style: TextStyle(color: Theme.of(context).secondaryHeaderColor),
              ),
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => TaskFormBottomSheet(),
              ),
            )
          ],
        ),
        body: BlocBuilder<TaskCubit, TaskState>(builder: (context, taskState) {
          if (taskState is TasksLoaded) {
            if (taskState.tasks.isNotEmpty) {
              // Show list of tasks if tasks exists
              return _buildVerticalListOfTasks(taskState, context);
            } else {
              // If there is no tags available, show a message
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "No tasks available",
                      style: TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Tap the button on the upper right corner to add tasks",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              );
            }
          } else if (taskState is TaskError) {
            return Center(
                child: Text("Error loading tags: ${taskState.message}"));
          } else {
            return const SizedBox.shrink();
          }
        }),
      ),
    );
  }

  Padding _buildVerticalListOfTasks(
      TasksLoaded tasksLoadedState, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: ReorderableListView.builder(
        itemCount: tasksLoadedState.tasks.length,
        itemBuilder: (context, index) {
          final task = tasksLoadedState.tasks[index];
          return TaskTile(
              key: Key(task.taskId.toString()),
              reorderableKey: Key(task.taskId.toString()),
              task: task,
              isFirst: index == 0,
              isLast: index == tasksLoadedState.tasks.length - 1,
              onTap: () => showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) => TaskFormBottomSheet(task: task),
                  ),
              onDismissed: (direction) {
                context
                    .read<TaskCubit>()
                    .updateTask(taskId: task.taskId, isCompleted: true);
              });
        },
        onReorder: (int oldIndex, int newIndex) {
          if (oldIndex < newIndex) {
            newIndex -= 1;
          }
          final task = tasksLoadedState.tasks.removeAt(oldIndex);
          tasksLoadedState.tasks.insert(newIndex, task);
          context.read<TaskCubit>().updateUncompletedTasksOrder(
              updatedOrder: tasksLoadedState.tasks
                  .map((e) => e.taskId.toString())
                  .join(','));
        },
      ),
    );
  }
}
