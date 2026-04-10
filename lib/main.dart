import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:myapp/app.dart';
import 'package:myapp/core/database/initial_data_seeder.dart';
import 'package:myapp/core/database/local_database.dart';
import 'package:myapp/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:myapp/features/auth/domain/repositories/auth_repository.dart';
import 'package:myapp/features/auth/domain/usecases/auth_usecases.dart';
import 'package:myapp/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:myapp/features/focus_session/data/datasources/focus_session_local_datasource.dart';
import 'package:myapp/features/focus_session/data/datasources/focus_session_remote_datasource.dart';
import 'package:myapp/features/focus_session/data/repositories/focus_session_repository_impl.dart';
import 'package:myapp/features/focus_session/domain/repositories/focus_session_repository.dart';
import 'package:myapp/features/focus_session/domain/usecases/focus_session_usecases.dart';
import 'package:myapp/features/focus_session/presentation/cubits/focus_session_cubit.dart';
import 'package:myapp/features/stats/domain/usecases/stats_usecases.dart';
import 'package:myapp/features/stats/presentation/cubits/stats_cubit.dart';
import 'package:myapp/features/tag/data/datasources/tag_local_datasource.dart';
import 'package:myapp/features/tag/data/datasources/tag_remote_datasource.dart';
import 'package:myapp/features/tag/data/repositories/tag_repository_impl.dart';
import 'package:myapp/features/tag/domain/repositories/tag_repository.dart';
import 'package:myapp/features/tag/domain/usecases/tag_usecases.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';
import 'package:myapp/features/task/data/datasources/task_local_datasource.dart';
import 'package:myapp/features/task/data/datasources/task_remote_datasource.dart';
import 'package:myapp/features/task/data/repositories/task_repository_impl.dart';
import 'package:myapp/features/task/domain/repositories/task_repository.dart';
import 'package:myapp/features/task/domain/usecases/task_usecases.dart';
import 'package:myapp/features/task/presentation/cubits/task_cubit.dart';
import 'package:myapp/config/firebase_options.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'core/utils/injector.dart';

const String _kInitialDataSeeded = 'initialDataSeeded';

Future<bool> isInitialDataSeeded() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool(_kInitialDataSeeded) ?? false;
}

Future<void> setInitialDataSeeded() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_kInitialDataSeeded, true);
}

void main() async {
  // firebase setup
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  initInjector();

  // Check if initial data has been seeded
  if (!(await isInitialDataSeeded())) {
    await InitialDataSeeder.seedInitialData(
        injector<TagUsecases>(),
        injector<TagRepository>(),
        injector<TaskRepository>(),
        injector<TaskUsecases>(),
        injector<FocusSessionUsecases>());

    // Set the flag to true after seeding
    await setInitialDataSeeded();
  }

  // run app
  runApp(MyApp());
}
