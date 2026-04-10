import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';

class TaskTile extends StatefulWidget {
  final TaskEntity task;
  final bool isFirst;
  final bool isLast;
  final bool isReorderable;
  final Key reorderableKey;
  final void Function()? onTap;
  final void Function(DismissDirection)? onDismissed;

  const TaskTile({
    super.key,
    required this.task,
    required this.isFirst,
    required this.isLast,
    this.isReorderable = true,
    required this.reorderableKey,
    required this.onTap,
    this.onDismissed,
  });

  @override
  State<TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends State<TaskTile> {
  Color? _tagColor;

  @override
  void initState() {
    super.initState();
    context.read<TagCubit>().fetchTagById(tagId: widget.task.tagId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TagCubit, TagState>(
      listener: (context, state) {
        if (state is TagLoadedById && state.tag.tagId == widget.task.tagId) {
          setState(() {
            _tagColor = state.tag.color;
          });
        }
      },
      child: Dismissible(
        key: Key(widget.task.taskId.toString()),
        direction: DismissDirection.horizontal,
        background: Container(
          color: Colors.green,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20.0),
          child: const Icon(Icons.check, color: Colors.white),
        ),
        secondaryBackground: Container(
          color: Colors.green,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.only(left: 20.0),
          child: const Icon(Icons.check, color: Colors.white),
        ),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.endToStart ||
              direction == DismissDirection.startToEnd) {
            widget.onDismissed?.call(direction);
            return true;
          }
          return false;
        },
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(widget.isFirst ? 8.0 : 0.0),
                topRight: Radius.circular(widget.isFirst ? 8.0 : 0.0),
                bottomLeft: Radius.circular(widget.isLast ? 8.0 : 0.0),
                bottomRight: Radius.circular(widget.isLast ? 8.0 : 0.0),
              ),
              child: Container(
                color: _tagColor ?? Colors.grey[500],
                padding: const EdgeInsets.all(10.0),
                child: ListTile(
                  onTap: widget.onTap,
                  title: Text(widget.task.taskName),
                  subtitle: Text(widget.task.description ?? ''),
                  trailing: ReorderableDragStartListener(
                    key: widget.reorderableKey,
                    index: 0,
                    child: widget.isReorderable
                        ? const Icon(Icons.drag_handle)
                        : const Icon(
                            Icons.drag_handle,
                            size: 35,
                          ),
                  ),
                ),
              ),
            ),
            if (!widget.isLast) const SizedBox(height: 2.0),
          ],
        ),
      ),
    );
  }
}
