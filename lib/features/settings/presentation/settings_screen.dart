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
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                'Appearance',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ),
            SwitchListTile(
              title: const Text('Dark mode'),
              subtitle: const Text('Toggle between dark and light theme'),
              value: isDarkMode,
              onChanged: (value) {
                context.read<SettingsCubit>().setDarkMode(value);
              },
            ),
            const Divider(height: 24),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                'Account',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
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
