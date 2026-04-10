// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TagModel _$TagModelFromJson(Map<String, dynamic> json) => TagModel(
      tagId: (json['tag_id'] as num).toInt(),
      name: json['name'] as String,
      color: (json['color'] as num).toInt(),
      lastUpdated: DateTime.parse(json['last_updated'] as String),
    );

Map<String, dynamic> _$TagModelToJson(TagModel instance) => <String, dynamic>{
      'tag_id': instance.tagId,
      'name': instance.name,
      'color': instance.color,
      'last_updated': instance.lastUpdated.toIso8601String(),
    };
