import 'package:flutter/material.dart';

class TagEntity {
  final int tagId;
  final String name;
  final Color color;
  final DateTime lastUpdated;

  TagEntity({
    required this.tagId,
    required this.name,
    required this.color,
    required this.lastUpdated,
  });

  TagEntity copyWith({
    String? newName,
    Color? newColor,
    required DateTime lastUpdated,
  }) {
    return TagEntity(
      tagId: tagId,
      name: newName ?? name,
      color: newColor ?? color,
      lastUpdated: lastUpdated,
    );
  }
}
