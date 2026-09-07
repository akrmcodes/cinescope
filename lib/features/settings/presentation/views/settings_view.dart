import 'package:cinescope/features/auth/logic/auth_cubit.dart';
import 'package:cinescope/features/auth/presentation/login_screen.dart';
import 'package:cinescope/features/settings/logic/settings_cubit.dart';
import 'package:cinescope/features/settings/logic/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// App settings — theme toggle and sign out.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    await context.read<AuthCubit>().signOut();
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final isDarkMode =
            state is SettingsLoaded ? state.isDarkMode : true;

        return ListView(
          children: [
            SwitchListTile(
              title: const Text('Dark mode'),
              value: isDarkMode,
              onChanged: (value) {
                context.read<SettingsCubit>().setDarkMode(value);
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
