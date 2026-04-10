import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:myapp/core/types/time_stamp_type.dart';
import 'package:myapp/features/focus_session/domain/entities/focus_session_entity.dart';
import 'package:myapp/features/stats/domain/usecases/stats_usecases.dart';
import 'package:myapp/features/task/domain/entities/task_entity.dart';

part 'stats_state.dart';

class StatsCubit extends Cubit<StatsState> {
  final StatsUsecases _statsUsecases;

  StatsCubit({required StatsUsecases statsUsecases})
      : _statsUsecases = statsUsecases,
        super(StatsInitial());

  Future<void> fetchFocusSessions({
    required DateTime date,
    required TimeStampType timeSpan,
  }) async {
    try {
      final focusSessions = await _statsUsecases.fetchFocusSessionsForTimeSpan(
        date: date,
        timeSpan: timeSpan,
      );
      emit(FocusSessionsLoaded(focusSessions));
    } catch (e) {
      emit(StatsError("Failed to get focus sessions: $e"));
    }
  }

  Future<void> fetchTasks({
    required DateTime date,
    required TimeStampType timeSpan,
  }) async {
    try {
      final tasks = await _statsUsecases.fetchCompletedTasksForTimeSpan(
        date: date,
        timeSpan: timeSpan,
      );
      emit(TasksLoaded(tasks));
    } catch (e) {
      emit(StatsError("Failed to get tasks: $e"));
    }
  }
}
