// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tags_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TagsOrderModel _$TagsOrderModelFromJson(Map<String, dynamic> json) =>
    TagsOrderModel(
      id: (json['id'] as num).toInt(),
      order: json['order'] as String,
      lastUpdated: DateTime.parse(json['last_updated'] as String),
    );

Map<String, dynamic> _$TagsOrderModelToJson(TagsOrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order': instance.order,
      'last_updated': instance.lastUpdated.toIso8601String(),
    };
