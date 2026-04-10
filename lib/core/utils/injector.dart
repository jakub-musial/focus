part of '../../../main.dart';

final injector = GetIt.instance;

void initInjector() {
  injector
    // Database
    ..registerLazySingleton<LocalDatabase>(LocalDatabase.new)
    ..registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance)

    // Data sources
    // Local
    ..registerLazySingleton<FocusSessionLocalDatasource>(
        () => FocusSessionDatasourceImpl(localDatabase: injector()))
    ..registerLazySingleton<TaskLocalDatasource>(
        () => TaskLocalDatasourceImpl(localDatabase: injector()))
    ..registerLazySingleton<TagLocalDatasource>(
        () => TagLocalDatasourceImpl(localDatabase: injector()))
    // Remote
    ..registerLazySingleton<FocusSessionRemoteDatasource>(
        () => FocusSessionFirestoreDatasourceImpl(firestore: injector()))
    ..registerLazySingleton<TaskRemoteDatasource>(
        () => TaskFirestoreDatasourceImpl(firestore: injector()))
    ..registerLazySingleton<TagRemoteDatasource>(
        () => TagFirestoreDatasourceImpl(firestore: injector()))

    // Repositories
    ..registerLazySingleton<FocusSessionRepository>(() =>
        FocusSessionRepositoryImpl(
            focusSessionLocalDatasource: injector(),
            focusSessionRemoteDatasource: injector(),
            authRepository: injector()))
    ..registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl(
        taskLocalDatasource: injector(),
        taskRemoteDatasource: injector(),
        authRepository: injector()))
    ..registerLazySingleton<TagRepository>(() => TagRepositoryImpl(
        tagLocalDatasource: injector(),
        tagRemoteDatasource: injector(),
        authRepository: injector()))
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl())

    // Usecases
    ..registerLazySingleton<FocusSessionUsecases>(
        () => FocusSessionUsecases(focusSessionRepository: injector()))
    ..registerLazySingleton<TaskUsecases>(
        () => TaskUsecases(taskRepository: injector()))
    ..registerLazySingleton<TagUsecases>(
        () => TagUsecases(tagRepository: injector()))
    ..registerLazySingleton<StatsUsecases>(() => StatsUsecases(
        focusSessionRepository: injector(), taskRepository: injector()))
    ..registerLazySingleton<AuthUsecases>(
        () => AuthUsecases(authRepository: injector()))

    // Cubits
    ..registerLazySingleton<FocusSessionCubit>(
        () => FocusSessionCubit(focusSessionUsecases: injector()))
    ..registerLazySingleton<TaskCubit>(
        () => TaskCubit(taskUsecases: injector()))
    ..registerLazySingleton<TagCubit>(() => TagCubit(tagUsecases: injector()))
    ..registerLazySingleton<StatsCubit>(
        () => StatsCubit(statsUsecases: injector()))
    ..registerLazySingleton<AuthCubit>(
        () => AuthCubit(authUsecases: injector()));
}
