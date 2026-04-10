import 'package:flutter/material.dart';
import 'package:myapp/features/auth/presentation/pages/auth_page.dart';
import 'package:myapp/features/focus_session/presentation/widgets/my_drawer_tile.dart';
import 'package:myapp/features/stats/presentation/pages/stats_page.dart';
import 'package:myapp/features/tag/presentation/pages/tag_page.dart';
import 'package:myapp/features/task/presentation/pages/task_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 200,
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Focus tile
              MyDrawerTile(
                title: 'Focus',
                icon: Icons.psychology,
                onTap: () => Navigator.pop(context),
              ),
              // Task tile
              MyDrawerTile(
                title: 'Tasks',
                icon: Icons.task,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const TaskPage()));
                },
              ),
              // Tag tile
              MyDrawerTile(
                title: 'Tags',
                icon: Icons.local_offer,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const TagPage()));
                },
              ),
              // Stats tile
              MyDrawerTile(
                title: 'Stats',
                icon: Icons.bar_chart,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const StatsPage()));
                },
              ),
              // Account tile
              MyDrawerTile(
                title: 'Account',
                icon: Icons.person,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const AuthPage()));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
