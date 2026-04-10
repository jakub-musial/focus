import 'package:myapp/features/task/domain/entities/task_entity.dart';
import 'package:myapp/features/task/domain/repositories/task_repository.dart';

class TaskUsecases {
  final TaskRepository _taskRepository;

  TaskUsecases({required TaskRepository taskRepository})
      : _taskRepository = taskRepository;

  Future<List<TaskEntity>> fetchAllTasks() async {
    try {
      return await _taskRepository.fetchAllTasks();
    } catch (e) {
      throw Exception('Failed to fetch tasks: $e');
    }
  }

  Future<TaskEntity> fetchTaskById({required int taskId}) async {
    try {
      final task = await _taskRepository.fetchTaskById(taskId: taskId);
      if (task != null) {
        return task;
      } else {
        throw Exception('Task not found');
      }
    } catch (e) {
      throw Exception('Failed to fetch task by id: $e');
    }
  }

  Future<List<TaskEntity>> fetchUncompletedTasks() async {
    try {
      return await _taskRepository.fetchUncompletedTasks();
    } catch (e) {
      throw Exception('Failed to fetch uncompleted tasks: $e');
    }
  }

  Future<List<TaskEntity>> fetchUncompletedTasksInOrder() async {
    try {
      final tasksOrdereString =
          await _taskRepository.fetchUncompletedTasksOrder();
      if (tasksOrdereString.isEmpty) {
        return [];
      }
      final taskIdsInOrder =
          tasksOrdereString.split(',').map(int.parse).toList();

      final allTasksUnordered = await _taskRepository.fetchUncompletedTasks();

      // Create a map for fast lookup of tasks by their ID
      final taskMap = {for (var task in allTasksUnordered) task.taskId: task};
      // Arrange tasks in the stored order
      final orderedTasks = taskIdsInOrder
          .map((id) => taskMap[id])
          .whereType<TaskEntity>() // Filters out null values for missing IDs
          .toList();

      return orderedTasks;
    } catch (e) {
      throw Exception('Failed to fetch uncompleted tasks in order: $e');
    }
  }

  Future<void> updateUncompletedTasksOrder(
      {required String updatedOrder}) async {
    try {
      await _taskRepository.updateUncompletedTasksOrder(
        updatedOrder: updatedOrder,
      );
    } catch (e) {
      throw Exception('Failed to update uncompleted tasks order: $e');
    }
  }

  Future<void> addTask({
    required String taskName,
    required String description,
    required int? tagId,
    bool isCompleted = false,
  }) async {
    try {
      // Clean up the taskName and description from leading and trailing whitespace
      final cleanedName = taskName.trim();
      final cleanedDescription = description.trim();
      if (cleanedName.isEmpty) {
        throw Exception('Task name cannot be empty');
      }

      // Create and add the task
      final newTaskEntity = TaskEntity(
        taskId: DateTime.now().millisecondsSinceEpoch,
        taskName: cleanedName,
        description: cleanedDescription,
        tagId: tagId,
        createdAt: DateTime.now(),
        completedAt: isCompleted ? DateTime.now() : null,
        lastUpdated: DateTime.now(),
      );
      await _taskRepository.addTask(newTaskEntity: newTaskEntity);

      // Update uncompleted task order
      final currentOrder = await _taskRepository.fetchUncompletedTasksOrder();
      await _taskRepository.updateUncompletedTasksOrder(
        updatedOrder: currentOrder.isEmpty
            ? "${newTaskEntity.taskId}"
            : "$currentOrder, ${newTaskEntity.taskId}",
      );
    } catch (e) {
      throw Exception('Failed to add task: $e');
    }
  }

  Future<void> updateTask({
    required int taskId,
    String? taskName,
    String? description,
    int? tagId,
    bool isCompleted = false,
  }) async {
    try {
      // Try to get task by taskId to ensure it exists
      final editedTask = await _taskRepository.fetchTaskById(taskId: taskId);
      if (editedTask == null) {
        throw Exception('Task with id $taskId not found');
      }

      // Create a new TaskEntity with the trimmed name
      final trimmedTaskName = taskName?.trim() ?? editedTask.taskName;
      final trimmedDescription = description?.trim() ?? editedTask.description;
      if (trimmedTaskName.isEmpty) {
        throw Exception('Task name cannot be empty');
      }
      final updatedTask = editedTask.copyWith(
        newTaskName: trimmedTaskName,
        newDescription: trimmedDescription ?? editedTask.description,
        newTagId: tagId ?? editedTask.tagId,
        newCompletedAt: isCompleted ? DateTime.now() : null,
        lastUpdated: DateTime.now(),
      );

      await _taskRepository.updateTask(updatedTask: updatedTask);
    } catch (e) {
      throw Exception('Failed to update task: $e');
    }
  }

  Future<void> deleteTask({required int taskId}) async {
    try {
      // Delete task
      await _taskRepository.deleteTask(taskId: taskId);

      // Update uncompleted tasks order
      final currentOrder = await _taskRepository.fetchUncompletedTasksOrder();
      final updatedOrder = currentOrder.replaceAll(', $taskId', '');
      await _taskRepository.updateUncompletedTasksOrder(
        updatedOrder: updatedOrder,
      );
    } catch (e) {
      throw Exception('Failed to delete task: $e');
    }
  }

  Future<void> markTaskAsCompleted({required int taskId}) async {
    try {
      await _taskRepository.markTaskAsCompleted(taskId: taskId);

      // Update uncompleted tasks order
      final currentOrder = await _taskRepository.fetchUncompletedTasksOrder();
      final updatedOrder =
          currentOrder.isEmpty ? "$taskId" : "$currentOrder, $taskId";
      await _taskRepository.updateUncompletedTasksOrder(
        updatedOrder: updatedOrder,
      );
    } catch (e) {
      throw Exception('Failed to mark task as completed: $e');
    }
  }

  Future<void> markTaskAsUncompleted({required int taskId}) async {
    try {
      await _taskRepository.markTaskAsUncompleted(taskId: taskId);

      // Update uncompleted tasks order
      final currentOrder = await _taskRepository.fetchUncompletedTasksOrder();
      final updatedOrder = currentOrder.replaceAll(', $taskId', '');
      await _taskRepository.updateUncompletedTasksOrder(
        updatedOrder: updatedOrder,
      );
    } catch (e) {
      throw Exception('Failed to mark task as uncompleted: $e');
    }
  }
}
