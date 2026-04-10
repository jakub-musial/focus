// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskModel _$TaskModelFromJson(Map<String, dynamic> json) => TaskModel(
      taskId: (json['task_id'] as num).toInt(),
      taskName: json['task_name'] as String,
      description: json['description'] as String?,
      tagId: (json['tag_id'] as num?)?.toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      lastUpdated: DateTime.parse(json['last_updated'] as String),
    );

Map<String, dynamic> _$TaskModelToJson(TaskModel instance) => <String, dynamic>{
      'task_id': instance.taskId,
      'task_name': instance.taskName,
      'description': instance.description,
      'tag_id': instance.tagId,
      'created_at': instance.createdAt.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
      'last_updated': instance.lastUpdated.toIso8601String(),
    };
