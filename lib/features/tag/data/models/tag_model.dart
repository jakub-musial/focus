import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:myapp/core/mappers/entity_convertible.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';

part 'tag_model.g.dart';

@JsonSerializable()
class TagModel with EntityConvertible<TagModel, TagEntity> {
  @JsonKey(name: 'tag_id')
  final int tagId;
  final String name;
  final int color;
  @JsonKey(name: 'last_updated')
  final DateTime lastUpdated;

  TagModel({
    required this.tagId,
    required this.name,
    required this.color,
    required this.lastUpdated,
  });

  factory TagModel.fromJson(Map<String, dynamic> json) {
    return _$TagModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TagModelToJson(this);

  @override
  TagEntity toEntity() => TagEntity(
        tagId: tagId,
        name: name,
        color: Color(color),
        lastUpdated: lastUpdated,
      );

  @override
  factory TagModel.fromEntity(TagEntity entity) => TagModel(
        tagId: entity.tagId,
        name: entity.name,
        color: entity.color.value,
        lastUpdated: entity.lastUpdated,
      );
}
