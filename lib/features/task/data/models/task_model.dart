import 'package:myapp/core/mappers/entity_convertible.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'task_model.g.dart';

@JsonSerializable()
class TaskModel with EntityConvertible<TaskModel, TaskEntity> {
  @JsonKey(name: 'task_id')
  final int taskId;
  @JsonKey(name: 'task_name')
  final String taskName;
  final String? description;
  @JsonKey(name: 'tag_id')
  final int? tagId;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'completed_at')
  final DateTime? completedAt;
  @JsonKey(name: 'last_updated')
  final DateTime lastUpdated;

  TaskModel({
    required this.taskId,
    required this.taskName,
    this.description,
    this.tagId,
    required this.createdAt,
    this.completedAt,
    required this.lastUpdated,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return _$TaskModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TaskModelToJson(this);

  @override
  TaskEntity toEntity() => TaskEntity(
        taskId: taskId,
        taskName: taskName,
        description: description,
        tagId: tagId,
        createdAt: createdAt,
        completedAt: completedAt,
        lastUpdated: lastUpdated,
      );

  @override
  factory TaskModel.fromEntity(TaskEntity entity) => TaskModel(
        taskId: entity.taskId,
        taskName: entity.taskName,
        description: entity.description,
        tagId: entity.tagId,
        createdAt: entity.createdAt,
        completedAt: entity.completedAt,
        lastUpdated: entity.lastUpdated,
      );
}
