import 'package:cinescope/features/auth/logic/auth_cubit.dart';
import 'package:cinescope/features/auth/logic/auth_state.dart';
import 'package:cinescope/features/auth/presentation/login_screen.dart';
import 'package:cinescope/features/movies/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// App launch screen — checks auth then routes to Login or Home.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0;
  bool _canNavigate = false;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().checkAuth();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) setState(() => _opacity = 1);
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() => _canNavigate = true);
      _navigate(context.read<AuthCubit>().state);
    });
  }

  void _navigate(AuthState state) {
    if (!_canNavigate || _hasNavigated || !mounted) return;

    if (state is Authenticated) {
      _hasNavigated = true;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else if (state is Unauthenticated || state is AuthError) {
      _hasNavigated = true;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) => _navigate(state),
      child: Scaffold(
        body: Center(
          child: AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 800),
            child: const Text(
              'CineScope',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF5A623),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
