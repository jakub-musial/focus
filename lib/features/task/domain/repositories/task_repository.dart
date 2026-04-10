import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';

abstract class TaskRepository {
  // Tasks
  Future<List<TaskEntity>> fetchAllTasks();
  Future<TaskEntity?> fetchTaskById({required int taskId});
  Future<List<TaskEntity>> fetchUncompletedTasks();
  Future<TaskEntity?> fetchUncompletedTaskById({required int taskId});
  Future<List<TaskEntity?>> fetchCompletedTasksForTimeSpan(
      {required DateTime date, required TimeStampType timeSpan});
  Future<void> addTask({required TaskEntity newTaskEntity});
  Future<void> updateTask({required TaskEntity updatedTask});
  Future<void> deleteTask({required int taskId});
  Future<void> markTaskAsCompleted({required int taskId});
  Future<void> markTaskAsUncompleted({required int taskId});

  // UncompletedTaskOrder
  Future<String> fetchUncompletedTasksOrder();
  Future<void> updateUncompletedTasksOrder({required String updatedOrder});
}
