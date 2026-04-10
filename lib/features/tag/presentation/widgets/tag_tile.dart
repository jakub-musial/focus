import 'package:flutter/material.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';

class TagTile extends StatelessWidget {
  final TagEntity tag;
  final bool isFirst;
  final bool isLast;
  final bool isReorderable;
  final Key reorderableKey;
  final void Function()? onTap;

  const TagTile({
    super.key,
    required this.tag,
    required this.isFirst,
    required this.isLast,
    this.isReorderable = true,
    required this.reorderableKey,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isFirst ? 8.0 : 0.0),
            topRight: Radius.circular(isFirst ? 8.0 : 0.0),
            bottomLeft: Radius.circular(isLast ? 8.0 : 0.0),
            bottomRight: Radius.circular(isLast ? 8.0 : 0.0),
          ),
          child: Container(
            color: Colors.grey[500],
            padding: const EdgeInsets.all(10.0),
            child: ListTile(
              onTap: onTap,
              leading: CircleAvatar(
                radius: 10,
                backgroundColor: tag.color,
              ),
              title: Text(tag.name),
              trailing: ReorderableDragStartListener(
                key: reorderableKey,
                index: 0,
                child: isReorderable
                    ? const Icon(Icons.drag_handle)
                    : const Icon(
                        Icons.drag_handle,
                        size: 35,
                      ),
              ),
            ),
          ),
        ),
        if (!isLast) const SizedBox(height: 2.0),
      ],
    );
  }
}
