import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:myapp/features/focus_session/presentation/cubits/focus_session_cubit.dart';
import 'package:myapp/features/focus_session/presentation/pages/focus_session_setup_page.dart';
import 'package:myapp/features/stats/presentation/cubits/stats_cubit.dart';
import 'package:myapp/features/tag/presentation/cubits/cubit/tag_cubit.dart';
import 'package:myapp/features/task/presentation/cubits/task_cubit.dart';
import 'package:myapp/main.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<FocusSessionCubit>(
            create: (context) => injector<FocusSessionCubit>()),
        BlocProvider<TaskCubit>(create: (context) => injector<TaskCubit>()),
        BlocProvider<TagCubit>(create: (context) => injector<TagCubit>()),
        BlocProvider<StatsCubit>(create: (context) => injector<StatsCubit>()),
        BlocProvider<AuthCubit>(create: (context) => injector<AuthCubit>()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: FocusSessionSetupPage(),
      ),
    );
  }
}
