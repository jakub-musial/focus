import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Import Bloc if you're using it
import 'package:myapp/features/auth/presentation/cubits/auth_cubit.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.account_circle,
            size: 100,
          ),
          const SizedBox(height: 20),
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              if (state is Authenticated) {
                return Text(
                  state.user.name,
                  style: const TextStyle(fontSize: 20),
                );
              } else {
                return const Text(
                  'User Name',
                  style: TextStyle(fontSize: 20),
                );
              }
            },
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {
              context.read<AuthCubit>().logout();
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
