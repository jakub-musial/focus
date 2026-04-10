import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:myapp/core/constans/database_constants.dart';
import 'package:myapp/core/types/focus_timer_type.dart';

part 'local_database.g.dart';

// Tags table
class Tags extends Table {
  IntColumn get tagId => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 64)();
  IntColumn get color => integer()();
  DateTimeColumn get lastUpdated => dateTime()();
}

// TagsOrder table
class TagsOrder extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get order => text().withLength()();
  DateTimeColumn get lastUpdated => dateTime()();
}

// FocusSession table
class FocusSessions extends Table {
  IntColumn get focusSessionId => integer().autoIncrement()();
  IntColumn get timerType => intEnum<FocusTimerType>()();
  IntColumn get tagId =>
      integer().nullable().references(Tags, #tagId)(); // Foreign key to Tags
  IntColumn get taskId => integer().nullable()(); // Optional taskId
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime()();
  IntColumn get focusSeconds => integer()();
  IntColumn get breakSeconds => integer()();
  DateTimeColumn get lastUpdated => dateTime()();
}

// FocusSessionSettings table
class FocusSessionSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get timerType => intEnum<FocusTimerType>()();
  IntColumn get countdownTime => integer()();
  IntColumn get customCountdownTime => integer().nullable()();
  IntColumn get lastSelectedTagId =>
      integer().nullable().references(Tags, #tagId)();
  IntColumn get lastSelectedTaskId => integer().nullable()();
  DateTimeColumn get lastUpdated => dateTime()();
}

// Tasks table
class Tasks extends Table {
  IntColumn get taskId => integer().autoIncrement()();
  TextColumn get taskName => text().withLength(min: 1, max: 64)();
  TextColumn get description => text().withLength(max: 255).nullable()();
  IntColumn get tagId =>
      integer().nullable().references(Tags, #tagId)(); // Foreign key to Tags
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  DateTimeColumn get lastUpdated => dateTime()();
}

// UncompletedTasksOrder table
class UncompletedTasksOrder extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get order => text().withLength()();
  DateTimeColumn get lastUpdated => dateTime()();
}

@DriftDatabase(tables: [
  Tags,
  TagsOrder,
  FocusSessions,
  FocusSessionSettings,
  Tasks,
  UncompletedTasksOrder,
])
class LocalDatabase extends _$LocalDatabase {
  LocalDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    // driftDatabase from package:drift_flutter stores the database in
    // getApplicationDocumentsDirectory().
    return driftDatabase(name: 'local_database');
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
        // ON CREATE
        onCreate: (migrator) async {
          // Create all tables
          await migrator.createAll();

          // Initialize TagsOrder with a default row
          await into(tagsOrder).insertOnConflictUpdate(
            TagsOrderCompanion(
              id: const Value(1),
              order: const Value(defaultTagsOrder), // Default empty order
              lastUpdated: Value(DateTime.now()),
            ),
          );

          // Initialize UncompletedTasksOrder with a default row
          await into(uncompletedTasksOrder).insertOnConflictUpdate(
            UncompletedTasksOrderCompanion(
              id: const Value(1),
              order: const Value(
                  defaultUncompletedTasksOrder), // Default empty order
              lastUpdated: Value(DateTime.now()),
            ),
          );

          // Initialize FocusSessionSettings with default values
          await into(focusSessionSettings)
              .insertOnConflictUpdate(FocusSessionSettingsCompanion(
            id: const Value(1),
            timerType: Value(defaultTimerType),
            countdownTime: const Value(defaultCountdownTime),
            lastSelectedTagId: const Value.absent(),
            lastSelectedTaskId: const Value.absent(),
            lastUpdated: Value(DateTime.now()),
          ));
        },

        // ON UPGRADE
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            // Add the TagsOrder table
            await migrator.createTable(tagsOrder);

            // Initialize TagsOrder with default row
            await into(tagsOrder).insertOnConflictUpdate(
              TagsOrderCompanion(
                id: const Value(1),
                order: const Value(defaultTagsOrder),
                lastUpdated: Value(DateTime.now()),
              ),
            );

            // Initialize UncompletedTasksOrder with a default row
            await into(uncompletedTasksOrder).insertOnConflictUpdate(
              UncompletedTasksOrderCompanion(
                id: const Value(1),
                order: const Value(
                    defaultUncompletedTasksOrder), // Default empty order
                lastUpdated: Value(DateTime.now()),
              ),
            );

            // Initialize FocusSessionSettings with default values
            await into(focusSessionSettings)
                .insertOnConflictUpdate(FocusSessionSettingsCompanion(
              id: const Value(1),
              timerType: Value(defaultTimerType),
              countdownTime: const Value(defaultCountdownTime),
              lastSelectedTagId: const Value.absent(),
              lastSelectedTaskId: const Value.absent(),
              lastUpdated: Value(DateTime.now()),
            ));
          }
        },
      );
}
