import 'package:flutter/material.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';

class TagChip extends StatelessWidget {
  final TagEntity tag;

  const TagChip({
    super.key,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(tag.name),
      backgroundColor: tag.color,
      labelStyle: const TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
