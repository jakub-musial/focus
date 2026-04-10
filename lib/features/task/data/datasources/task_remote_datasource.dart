import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/features/task/data/models/task_model.dart';
import 'package:myapp/features/task/data/models/uncompleted_tasks_order_model.dart';

abstract class TaskRemoteDatasource {
  Future<void> addRemoteTask({required TaskModel task, required String userId});
  Future<void> deleteRemoteTask({required int taskId, required String userId});
  Future<void> markRemoteTaskAsCompleted(
      {required int taskId, required String userId});
  Future<void> markRemoteTaskAsUncompleted(
      {required int taskId, required String userId});
  Future<void> updateRemoteTask(
      {required TaskModel updatedTask, required String userId});
  Future<void> updateUncompletedTasksOrder(
      {required UncompletedTasksOrderModel updatedUncompletedTasksOrderModel,
      required String userId});
}

class TaskFirestoreDatasourceImpl implements TaskRemoteDatasource {
  final FirebaseFirestore _firestore;

  TaskFirestoreDatasourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  // Helper to get the tasks collection for the user
  CollectionReference<Map<String, dynamic>> _tasksCollection(String userId) =>
      _firestore.collection('users').doc(userId).collection('Tasks');

  // Helper to get the uncompleted tasks order document for the user
  DocumentReference<Map<String, dynamic>> _uncompletedTasksOrderDocument(
          String userId) =>
      _firestore
          .collection('users')
          .doc(userId)
          .collection('Settings')
          .doc('UncompletedTasksOrder');

  @override
  Future<void> addRemoteTask(
      {required TaskModel task, required String userId}) async {
    try {
      await _tasksCollection(userId)
          .doc(task.taskId.toString())
          .set(task.toJson());
    } catch (e) {
      throw Exception('Failed to add remote task: $e');
    }
  }

  @override
  Future<void> deleteRemoteTask(
      {required int taskId, required String userId}) async {
    try {
      await _tasksCollection(userId).doc(taskId.toString()).delete();
    } catch (e) {
      throw Exception('Failed to delete remote task: $e');
    }
  }

  @override
  Future<void> markRemoteTaskAsCompleted(
      {required int taskId, required String userId}) async {
    try {
      await _tasksCollection(userId)
          .doc(taskId.toString())
          .update({'completedAt': DateTime.now()});
    } catch (e) {
      throw Exception('Failed to mark remote task as completed: $e');
    }
  }

  @override
  Future<void> markRemoteTaskAsUncompleted(
      {required int taskId, required String userId}) async {
    try {
      await _tasksCollection(userId)
          .doc(taskId.toString())
          .update({'completedAt': null});
    } catch (e) {
      throw Exception('Failed to mark remote task as uncompleted: $e');
    }
  }

  @override
  Future<void> updateRemoteTask(
      {required TaskModel updatedTask, required String userId}) async {
    try {
      await _tasksCollection(userId)
          .doc(updatedTask.taskId.toString())
          .update(updatedTask.toJson());
    } catch (e) {
      throw Exception('Failed to update remote task: $e');
    }
  }

  @override
  Future<void> updateUncompletedTasksOrder(
      {required UncompletedTasksOrderModel updatedUncompletedTasksOrderModel,
      required String userId}) async {
    try {
      await _uncompletedTasksOrderDocument(userId)
          .set(updatedUncompletedTasksOrderModel.toJson());
    } catch (e) {
      throw Exception('Failed to update remote uncompleted tasks order: $e');
    }
  }
}
