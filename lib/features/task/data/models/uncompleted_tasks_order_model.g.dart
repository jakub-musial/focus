// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uncompleted_tasks_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UncompletedTasksOrderModel _$UncompletedTasksOrderModelFromJson(
        Map<String, dynamic> json) =>
    UncompletedTasksOrderModel(
      id: (json['id'] as num).toInt(),
      order: json['order'] as String,
      lastUpdated: DateTime.parse(json['last_updated'] as String),
    );

Map<String, dynamic> _$UncompletedTasksOrderModelToJson(
        UncompletedTasksOrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order': instance.order,
      'last_updated': instance.lastUpdated.toIso8601String(),
    };
