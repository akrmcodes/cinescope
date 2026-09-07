import 'package:cinescope/app/main_shell.dart';
import 'package:cinescope/features/auth/presentation/manager/auth_cubit.dart';
import 'package:cinescope/features/auth/presentation/manager/auth_state.dart';
import 'package:cinescope/features/auth/presentation/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// App launch view — checks auth then routes to Login or Home.
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  bool _canNavigate = false;

  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().checkAuth();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      _canNavigate = true;
      _navigate(context.read<AuthCubit>().state);
    });
  }

  void _navigate(AuthState state) {
    if (!_canNavigate || !mounted) return;

    if (state is Authenticated) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainShell()),
      );
    } else if (state is Unauthenticated || state is AuthError) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginView()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) => _navigate(state),
      child: const Scaffold(
        body: Center(
          child: Text(
            'CineScope',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF5A623),
            ),
          ),
        ),
      ),
    );
  }
}
