import 'package:flutter/material.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';

final defaultTag = TagEntity(
  tagId: 0,
  name: 'Untagged',
  color: Colors.grey[300]!,
  lastUpdated: DateTime.fromMillisecondsSinceEpoch(0),
);
