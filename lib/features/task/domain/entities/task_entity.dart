class TaskEntity {
  final int taskId;
  final String taskName;
  final String? description;
  final int? tagId;
  final DateTime createdAt;
  final DateTime? completedAt;
  final DateTime lastUpdated;

  TaskEntity({
    required this.taskId,
    required this.taskName,
    this.description,
    required this.tagId,
    required this.createdAt,
    this.completedAt,
    required this.lastUpdated,
  });

  TaskEntity copyWith({
    String? newTaskName,
    String? newDescription,
    int? newTagId,
    DateTime? newCompletedAt,
    required DateTime lastUpdated,
  }) {
    return TaskEntity(
      taskId: taskId,
      taskName: newTaskName ?? taskName,
      description: newDescription ?? description,
      tagId: newTagId ?? tagId,
      createdAt: createdAt,
      completedAt: newCompletedAt,
      lastUpdated: lastUpdated,
    );
  }
}
