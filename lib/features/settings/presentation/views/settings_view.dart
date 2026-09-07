import 'package:cinescope/cubits/theme_cubit/theme_cubit.dart';
import 'package:cinescope/cubits/theme_cubit/theme_state.dart';
import 'package:cinescope/features/auth/presentation/manager/auth_cubit.dart';
import 'package:cinescope/features/auth/presentation/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// App settings — theme toggle and sign out.
class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  Future<void> _signOut(BuildContext context) async {
    await context.read<AuthCubit>().signOut();
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final isDarkMode = state is ThemeLoaded ? state.isDarkMode : true;

        return ListView(
          children: [
            SwitchListTile(
              title: const Text('Dark mode'),
              value: isDarkMode,
              onChanged: (value) {
                context.read<ThemeCubit>().setDarkMode(value);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sign out'),
              onTap: () => _signOut(context),
            ),
          ],
        );
      },
    );
  }
}
