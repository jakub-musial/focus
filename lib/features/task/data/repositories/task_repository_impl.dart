import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:myapp/features/auth/domain/repositories/auth_repository.dart';
import 'package:myapp/features/task/data/datasources/task_local_datasource.dart';
import 'package:myapp/features/task/data/datasources/task_remote_datasource.dart';
import 'package:myapp/features/task/data/models/task_model.dart';
import 'package:myapp/features/task/data/models/uncompleted_tasks_order_model.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';
import 'package:myapp/features/task/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDatasource _taskLocalDatasource;
  final TaskRemoteDatasource _taskRemoteDatasource;
  final AuthRepository _authRepository;

  TaskRepositoryImpl(
      {required TaskLocalDatasource taskLocalDatasource,
      required TaskRemoteDatasource taskRemoteDatasource,
      required AuthRepository authRepository})
      : _taskLocalDatasource = taskLocalDatasource,
        _taskRemoteDatasource = taskRemoteDatasource,
        _authRepository = authRepository;

  // Tasks
  @override
  Future<List<TaskEntity>> fetchAllTasks() async {
    try {
      final allTaskModels = await _taskLocalDatasource.fetchAllTasks();
      final allTaskEntites =
          allTaskModels.map((taskModel) => taskModel.toEntity()).toList();
      return allTaskEntites;
    } catch (e) {
      throw Exception('Failed to fetch tasks: $e');
    }
  }

  @override
  Future<List<TaskEntity>> fetchUncompletedTasks() async {
    try {
      final uncompletedTaskModels =
          await _taskLocalDatasource.fetchUncompletedTasks();
      final uncompletedTaskEntities = uncompletedTaskModels
          .map((taskModel) => taskModel.toEntity())
          .toList();
      return uncompletedTaskEntities;
    } catch (e) {
      throw Exception("Error getting uncompleted tasks: $e");
    }
  }

  @override
  Future<TaskEntity?> fetchTaskById({required int taskId}) async {
    try {
      final taskModel =
          await _taskLocalDatasource.fetchTaskById(taskId: taskId);
      if (taskModel != null) {
        final taskEntity = taskModel.toEntity();
        return taskEntity;
      } else {
        return null;
      }
    } catch (e) {
      throw Exception("Error getting tag: $e");
    }
  }

  @override
  Future<TaskEntity?> fetchUncompletedTaskById({required int taskId}) async {
    try {
      final taskModel =
          await _taskLocalDatasource.fetchTaskById(taskId: taskId);
      if (taskModel != null) {
        final taskEntity = taskModel.toEntity();
        return taskEntity;
      } else {
        return null;
      }
    } catch (e) {
      throw Exception("Error getting task: $e");
    }
  }

  @override
  Future<List<TaskEntity?>> fetchCompletedTasksForTimeSpan(
      {required DateTime date, required TimeStampType timeSpan}) async {
    try {
      final focusSessionsModels = await _taskLocalDatasource
          .fetchCompletedTasksForTimeSpan(date: date, timeSpan: timeSpan);
      final List<TaskEntity?> focusSessions = focusSessionsModels
          .map((taskModel) => taskModel?.toEntity())
          .toList();
      return focusSessions;
    } catch (e) {
      throw Exception('Failed to fetch focus sessions for time span: $e');
    }
  }

  @override
  Future<void> addTask({required TaskEntity newTaskEntity}) async {
    try {
      final taskModel = TaskModel.fromEntity(newTaskEntity);
      // Local
      await _taskLocalDatasource.addLocalTask(task: taskModel);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _taskRemoteDatasource.addRemoteTask(
            task: taskModel, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception("Error adding task: $e");
    }
  }

  @override
  Future<void> updateTask({required TaskEntity updatedTask}) async {
    try {
      final updatedTaskModel = TaskModel.fromEntity(updatedTask);
      // Local
      await _taskLocalDatasource.updateLocalTask(updatedTask: updatedTaskModel);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _taskRemoteDatasource.updateRemoteTask(
            updatedTask: updatedTaskModel, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception("Error updating tag: $e");
    }
  }

  @override
  Future<void> deleteTask({required int taskId}) async {
    try {
      // Local
      await _taskLocalDatasource.deleteLocalTask(taskId: taskId);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _taskRemoteDatasource.deleteRemoteTask(
            taskId: taskId, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception("Error updating task: $e");
    }
  }

  @override
  Future<void> markTaskAsCompleted({required int taskId}) async {
    try {
      // Local
      await _taskLocalDatasource.markLocalTaskAsCompleted(taskId: taskId);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _taskRemoteDatasource.markRemoteTaskAsCompleted(
            taskId: taskId, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception('Failed to mark task as completed: $e');
    }
  }

  @override
  Future<void> markTaskAsUncompleted({required int taskId}) async {
    try {
      // Local
      await _taskLocalDatasource.markLocalTaskAsUncompleted(taskId: taskId);
      // Remote
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _taskRemoteDatasource.markRemoteTaskAsUncompleted(
            taskId: taskId, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception('Failed to mark task as uncompleted: $e');
    }
  }

  // UncompletedTaskOrder
  @override
  Future<String> fetchUncompletedTasksOrder() {
    try {
      final uncompletedTaskOrder =
          _taskLocalDatasource.fetchUncompletedTasksOrder();
      return uncompletedTaskOrder;
    } catch (e) {
      throw Exception('Failed to fetch uncompleted task order: $e');
    }
  }

  @override
  Future<void> updateUncompletedTasksOrder(
      {required String updatedOrder}) async {
    try {
      final updatedUncompletedTasksOrderModel = UncompletedTasksOrderModel(
        id: 1,
        order: updatedOrder,
        lastUpdated: DateTime.now(),
      );

      // Local
      await _taskLocalDatasource.updateUncompletedTasksOrder(
          updatedUncompletedTasksOrderModel: updatedUncompletedTasksOrderModel);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _taskRemoteDatasource.updateUncompletedTasksOrder(
            updatedUncompletedTasksOrderModel:
                updatedUncompletedTasksOrderModel,
            userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception('Failed to update uncompleted task order: $e');
    }
  }
}
