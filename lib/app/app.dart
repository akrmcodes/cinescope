import 'package:cinescope/app/theme.dart';
import 'package:cinescope/backend/data/backend_service.dart';
import 'package:cinescope/backend/logic/recommendation_cubit.dart';
import 'package:cinescope/core/services/api_service.dart';
import 'package:cinescope/core/services/prefs_service.dart';
import 'package:cinescope/features/auth/data/auth_service.dart';
import 'package:cinescope/features/auth/logic/auth_cubit.dart';
import 'package:cinescope/features/movies/data/movie_repository.dart';
import 'package:cinescope/features/movies/logic/detail/detail_cubit.dart';
import 'package:cinescope/features/movies/logic/home/home_cubit.dart';
import 'package:cinescope/features/movies/logic/search/search_cubit.dart';
import 'package:cinescope/features/watchlist/data/watchlist_service.dart';
import 'package:cinescope/features/watchlist/logic/watchlist_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Root widget: provides all Cubits and configures [MaterialApp].
class CineScopeApp extends StatelessWidget {
  const CineScopeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final prefsService = PrefsService();
    final apiService = ApiService();
    final movieRepository = MovieRepository(apiService);
    final watchlistService = WatchlistService();
    final backendService = BackendService();

    final userId = FirebaseAuth.instance.currentUser?.uid ?? '';

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthCubit(authService, prefsService),
        ),
        BlocProvider(
          create: (_) => WatchlistCubit(watchlistService, userId),
        ),
        BlocProvider(
          create: (_) => HomeCubit(movieRepository),
        ),
        BlocProvider(
          create: (_) => SearchCubit(movieRepository),
        ),
        BlocProvider(
          create: (_) => DetailCubit(movieRepository),
        ),
        BlocProvider(
          create: (_) => RecommendationCubit(backendService),
        ),
      ],
      child: MaterialApp(
        title: 'CineScope',
        theme: cineScopeTheme,
        debugShowCheckedModeBanner: false,
        home: const _AppHomePlaceholder(),
      ),
    );
  }
}

/// Temporary home until [SplashScreen] is added in Phase 5.4.
class _AppHomePlaceholder extends StatelessWidget {
  const _AppHomePlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'CineScope',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFFF5A623),
          ),
        ),
      ),
    );
  }
}
