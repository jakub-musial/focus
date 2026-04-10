import 'package:flutter/material.dart';
import 'package:myapp/core/types/focus_timer_type.dart';
import 'dart:math';

import 'package:myapp/features/focus_session/domain/usecases/focus_session_usecases.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';
import 'package:myapp/features/tag/domain/repositories/tag_repository.dart';
import 'package:myapp/features/tag/domain/usecases/tag_usecases.dart';
import 'package:myapp/features/task/domain/repositories/task_repository.dart';
import 'package:myapp/features/task/domain/usecases/task_usecases.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';

class InitialDataSeeder {
  // Renamed for better clarity
  static Future<void> seedInitialData(
      TagUsecases tagUsecases,
      TagRepository tagRepository,
      TaskRepository taskRepository,
      TaskUsecases taskUsecases,
      FocusSessionUsecases focusSessionUsecases) async {
    final random = Random();

    // 1. Insert Tags
    final tagNames = [
      'Work',
      'Study',
      'Reading',
      'Exercise',
      'Music',
      'Coding',
      'Gaming',
      'Relaxing',
      'Social',
      'Hobbies'
    ];
    final tagColors = [
      Colors.red.value,
      Colors.green.value,
      Colors.blue.value,
      Colors.amber.value,
      Colors.orange.value,
      Colors.purple.value,
      Colors.cyan.value,
      Colors.pink.value,
      Colors.grey.value,
      Colors.brown.value,
    ];

    for (int i = 0; i < tagNames.length; i++) {
      await tagRepository.addTag(
          newTagEntity: TagEntity(
              tagId: i + 1,
              name: tagNames[i],
              color: Color(tagColors[i]),
              lastUpdated: DateTime.now()));
    }

    await tagUsecases.updateTagsOrder(
        updatedOrder: "1, 2, 3, 4, 5, 6, 7, 8, 9, 10");

    // 2. Insert Focus Sessions
    final years = [2022, 2023, 2024];
    for (final year in years) {
      for (int month = 1; month <= 12; month++) {
        for (int day = 1; day <= 30; day++) {
          if (random.nextInt(3) == 0) {
            final startTime = DateTime(year, month, day, random.nextInt(24),
                random.nextInt(60), random.nextInt(60));
            final focusMinutes = random.nextInt(240) + 10;
            final focusSeconds = focusMinutes * 60;
            final endTime = startTime.add(Duration(minutes: focusMinutes));
            final randomTimerTypeIndex =
                random.nextInt(FocusTimerType.values.length);
            final randomTimerType = FocusTimerType.values[randomTimerTypeIndex];

            await focusSessionUsecases.addFocusSession(
              focusTimerType: randomTimerType,
              tagId: random.nextInt(tagNames.length) + 1,
              taskId: random.nextInt(10) + 1,
              startTime: startTime,
              endTime: endTime,
              focusSeconds: focusSeconds,
              breakSeconds: (random.nextInt(15) + 5) * 60,
            );
          }
        }
      }
    }

    // 3. Insert Tasks
    for (int i = 0; i < 50; i++) {
      final year = years[random.nextInt(years.length)];
      final month = random.nextInt(12) + 1;
      final day = random.nextInt(30) + 1;
      final completed = random.nextBool();

      await taskRepository.addTask(
        // Call addTask on the repository
        newTaskEntity: TaskEntity(
            taskId: i,
            taskName: 'Task ${i + 1}',
            description: 'Description for task ${i + 1}',
            tagId: random.nextInt(tagNames.length) + 1,
            createdAt: DateTime.now(),
            completedAt: completed ? DateTime(year, month, day) : null,
            lastUpdated: DateTime.now()),
      );
    }

    // 4. Update Uncompleted Tasks Order
    final uncompletedTasks = await taskUsecases.fetchUncompletedTasks();
    final uncompletedTasksOrder =
        uncompletedTasks.map((task) => task.taskId).toList()..shuffle(random);

    await taskUsecases.updateUncompletedTasksOrder(
      updatedOrder: uncompletedTasksOrder.join(','),
    );
  }
}
