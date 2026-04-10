import 'package:drift/drift.dart';
import 'package:myapp/core/constans/database_constants.dart';
import 'package:myapp/core/database/local_database.dart';
import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:myapp/features/task/data/models/task_model.dart';
import 'package:myapp/features/task/data/models/uncompleted_tasks_order_model.dart';

abstract class TaskLocalDatasource {
  // Tasks
  Future<List<TaskModel>> fetchAllTasks();
  Future<TaskModel?> fetchTaskById({required int taskId});
  Future<List<TaskModel>> fetchUncompletedTasks();
  Future<TaskModel?> fetchUncompletedTaskById({required int taskId});
  Future<List<TaskModel?>> fetchCompletedTasksForTimeSpan(
      {required DateTime date, required TimeStampType timeSpan});
  Future<void> addLocalTask({required TaskModel task});
  Future<void> updateLocalTask({required TaskModel updatedTask});
  Future<void> deleteLocalTask({required int taskId});
  Future<void> markLocalTaskAsCompleted({required int taskId});
  Future<void> markLocalTaskAsUncompleted({required int taskId});

  // UncompletedTasksOrder
  Future<String> fetchUncompletedTasksOrder();
  Future<void> updateUncompletedTasksOrder(
      {required UncompletedTasksOrderModel updatedUncompletedTasksOrderModel});
}

class TaskLocalDatasourceImpl implements TaskLocalDatasource {
  final LocalDatabase _localDatabase;

  TaskLocalDatasourceImpl({required LocalDatabase localDatabase})
      : _localDatabase = localDatabase;

  // Tasks
  @override
  Future<void> addLocalTask({required TaskModel task}) async {
    try {
      await _localDatabase.into(_localDatabase.tasks).insert(TasksCompanion(
          taskId: Value(task.taskId),
          taskName: Value(task.taskName),
          description: Value(task.description),
          tagId: Value(task.tagId),
          createdAt: Value(task.createdAt),
          completedAt: Value(task.completedAt),
          lastUpdated: Value(task.lastUpdated)));
    } catch (e) {
      throw Exception('Failed to add task: $e');
    }
  }

  @override
  Future<void> deleteLocalTask({required int taskId}) async {
    try {
      await (_localDatabase.delete(_localDatabase.tasks)
            ..where((tasks) => tasks.taskId.equals(taskId)))
          .go();
    } catch (e) {
      throw Exception("Error deleting tag: $e");
    }
  }

  @override
  Future<List<TaskModel>> fetchAllTasks() async {
    try {
      final taskData = await _localDatabase.select(_localDatabase.tasks).get();
      final List<TaskModel> allTasks = taskData
          .map((row) => TaskModel(
              taskId: row.taskId,
              taskName: row.taskName,
              description: row.description,
              tagId: row.tagId,
              createdAt: row.createdAt,
              completedAt: row.completedAt,
              lastUpdated: row.lastUpdated))
          .toList();
      return allTasks;
    } catch (e) {
      throw Exception("Error getting tasks: $e");
    }
  }

  @override
  Future<List<TaskModel>> fetchUncompletedTasks() async {
    try {
      final uncompletedTaskData =
          await (_localDatabase.select(_localDatabase.tasks)
                ..where((tasks) => tasks.completedAt.isNull()))
              .get();
      final List<TaskModel> uncompletedTasks = uncompletedTaskData
          .map((row) => TaskModel(
              taskId: row.taskId,
              taskName: row.taskName,
              description: row.description,
              tagId: row.tagId,
              createdAt: row.createdAt,
              completedAt: row.completedAt,
              lastUpdated: row.lastUpdated))
          .toList();
      return uncompletedTasks;
    } catch (e) {
      throw Exception("Error getting uncompleted tasks: $e");
    }
  }

  @override
  Future<TaskModel?> fetchTaskById({required int taskId}) async {
    try {
      final taskData = await (_localDatabase.select(_localDatabase.tasks)
            ..where((tasks) => tasks.taskId.equals(taskId)))
          .getSingleOrNull();

      if (taskData != null) {
        return TaskModel(
          taskId: taskData.taskId,
          taskName: taskData.taskName,
          description: taskData.description,
          tagId: taskData.tagId,
          createdAt: taskData.createdAt,
          completedAt: taskData.completedAt,
          lastUpdated: taskData.lastUpdated,
        );
      } else {
        return null; // Task not found
      }
    } catch (e) {
      throw Exception("Error getting task: $e");
    }
  }

  @override
  Future<TaskModel?> fetchUncompletedTaskById({required int taskId}) async {
    try {
      final taskData = await (_localDatabase.select(_localDatabase.tasks)
            ..where((tasks) => tasks.taskId.equals(taskId))
            ..where((tasks) => tasks.completedAt.isNotNull()))
          .getSingleOrNull();

      if (taskData != null) {
        return TaskModel(
          taskId: taskData.taskId,
          taskName: taskData.taskName,
          description: taskData.description,
          tagId: taskData.tagId,
          createdAt: taskData.createdAt,
          completedAt: taskData.completedAt,
          lastUpdated: taskData.lastUpdated,
        );
      } else {
        return null; // Task not found or is completed
      }
    } catch (e) {
      throw Exception("Error getting task: $e");
    }
  }

  @override
  Future<List<TaskModel?>> fetchCompletedTasksForTimeSpan(
      {required DateTime date, required TimeStampType timeSpan}) async {
    try {
      final query = _localDatabase.select(_localDatabase.tasks)
        ..where((task) => task.completedAt.isNotNull());

      switch (timeSpan) {
        // DAY
        case TimeStampType.day:
          final startOfDay = DateTime(date.year, date.month, date.day);
          final endOfDay =
              DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
          query.where(
              (task) => task.completedAt.isBetweenValues(startOfDay, endOfDay));
          break;
        // WEEK
        case TimeStampType.week:
          final startOfWeek = date.subtract(
              Duration(days: date.weekday - 1)); // always return monday
          final endOfWeek =
              startOfWeek.add(Duration(days: 6)); // always return sunday
          query.where((task) =>
              task.completedAt.isBetweenValues(startOfWeek, endOfWeek));
          break;
        // MONTH
        case TimeStampType.month:
          final startOfMonth = DateTime(date.year, date.month, 1);
          final endOfMonth = DateTime(date.year, date.month + 1, 0);
          query.where((task) =>
              task.completedAt.isBetweenValues(startOfMonth, endOfMonth));
          break;
        // YEAR
        case TimeStampType.year:
          final startOfYear = DateTime(date.year);
          final endOfYear = DateTime(date.year, 12, 31, 23, 59, 59, 999);
          query.where((task) =>
              task.completedAt.isBetweenValues(startOfYear, endOfYear));
          break;
      }

      final completedTasksData = await query.get();
      final List<TaskModel?> completedTasks = completedTasksData
          .map((row) => TaskModel(
              taskId: row.taskId,
              taskName: row.taskName,
              description: row.description,
              tagId: row.tagId,
              createdAt: row.createdAt,
              completedAt: row.completedAt,
              lastUpdated: row.lastUpdated))
          .toList();
      return completedTasks;
    } catch (e) {
      throw Exception('Failed to fetch completed tasks for time span: $e');
    }
  }

  @override
  Future<void> updateLocalTask({required TaskModel updatedTask}) async {
    try {
      await (_localDatabase.update(_localDatabase.tasks)
            ..where((tasks) => tasks.taskId.equals(updatedTask.taskId)))
          .write(TasksCompanion(
        taskId: Value(updatedTask.taskId),
        taskName: Value(updatedTask.taskName),
        description: Value(updatedTask.description),
        tagId: Value(updatedTask.tagId),
        createdAt: Value(updatedTask.createdAt),
        completedAt: Value(updatedTask.completedAt),
        lastUpdated: Value(updatedTask.lastUpdated),
      ));
    } catch (e) {
      throw Exception("Error updating task: $e");
    }
  }

  @override
  Future<void> markLocalTaskAsCompleted({required int taskId}) async {
    try {
      await (_localDatabase.update(_localDatabase.tasks)
            ..where((tasks) => tasks.taskId.equals(taskId)))
          .write(TasksCompanion(
        completedAt: Value(DateTime.now()),
      ));
    } catch (e) {
      throw Exception("Error marking task as completed: $e");
    }
  }

  @override
  Future<void> markLocalTaskAsUncompleted({required int taskId}) async {
    try {
      await (_localDatabase.update(_localDatabase.tasks)
            ..where((tasks) => tasks.taskId.equals(taskId)))
          .write(TasksCompanion(
        completedAt: Value(null),
      ));
    } catch (e) {
      throw Exception("Error marking task as uncompleted: $e");
    }
  }

  // UncompletedTasksOrder
  @override
  Future<String> fetchUncompletedTasksOrder() async {
    try {
      final uncompletedTasksOrder =
          await (_localDatabase.select(_localDatabase.uncompletedTasksOrder))
              .getSingleOrNull();

      if (uncompletedTasksOrder != null) {
        return uncompletedTasksOrder.order;
      } else {
        // Insert a default row if none exists
        await _localDatabase
            .into(_localDatabase.uncompletedTasksOrder)
            .insertOnConflictUpdate(
              UncompletedTasksOrderCompanion(
                id: const Value(1),
                order: const Value(defaultUncompletedTasksOrder),
                lastUpdated: Value(DateTime.now()),
              ),
            );
        return '';
      }
    } catch (e) {
      throw Exception("Error getting uncompleted tasks order: $e");
    }
  }

  @override
  Future<void> updateUncompletedTasksOrder(
      {required UncompletedTasksOrderModel
          updatedUncompletedTasksOrderModel}) async {
    try {
      await (_localDatabase.update(_localDatabase.uncompletedTasksOrder)
            ..where(
                (uncompletedTasksOrder) => uncompletedTasksOrder.id.equals(1)))
          .write(UncompletedTasksOrderCompanion(
        order: Value(updatedUncompletedTasksOrderModel.order),
        lastUpdated: Value(DateTime.now()),
      ));
    } catch (e) {
      throw Exception("Error updating uncompleted tasks order: $e");
    }
  }
}
