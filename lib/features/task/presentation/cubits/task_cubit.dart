import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';
import 'package:myapp/features/task/domain/usecases/task_usecases.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  final TaskUsecases _taskUsecases;

  TaskCubit({required TaskUsecases taskUsecases})
      : _taskUsecases = taskUsecases,
        super(TaskInitial());

  void addTask({
    required String taskName,
    required String description,
    required int? tagId,
    bool isCompleted = false,
  }) async {
    try {
      await _taskUsecases.addTask(
        taskName: taskName,
        description: description,
        tagId: tagId,
        isCompleted: isCompleted,
      );
      emit(TaskAdded());
      await fetchUncompletedTasksInOrder();
    } catch (e) {
      emit(TaskError("Failed to add task: $e"));
    }
  }

  Future<void> updateTask({
    required int taskId,
    String? taskName,
    String? description,
    int? tagId,
    bool isCompleted = false,
  }) async {
    await _taskUsecases.updateTask(
      taskId: taskId,
      taskName: taskName,
      description: description,
      tagId: tagId,
      isCompleted: isCompleted,
    );
    emit(TaskUpdated());
    await fetchUncompletedTasksInOrder();
  }

  Future<void> deleteTask({required int taskId}) async {
    try {
      await _taskUsecases.deleteTask(taskId: taskId);
      emit(TaskDeleted());
      await fetchUncompletedTasksInOrder();
    } catch (e) {
      emit(TaskError("Failed to delete task: $e"));
    }
  }

  Future<void> fetchUncompletedTasksInOrder() async {
    try {
      final tasks = await _taskUsecases.fetchUncompletedTasksInOrder();
      emit(TasksLoaded(tasks));
    } catch (e) {
      throw Exception('Failed to fetch uncompleted tasks in order: $e');
    }
  }

  Future<void> updateUncompletedTasksOrder(
      {required String updatedOrder}) async {
    try {
      await _taskUsecases.updateUncompletedTasksOrder(
          updatedOrder: updatedOrder);
      await fetchUncompletedTasksInOrder();
    } catch (e) {
      emit(TaskError("Failed to update uncompleted tasks order: $e"));
    }
  }
}
