import 'package:cinescope/core/theme/app_theme.dart';
import 'package:cinescope/core/services/api_service.dart';
import 'package:cinescope/core/services/prefs_service.dart';
import 'package:cinescope/cubits/theme_cubit/theme_cubit.dart';
import 'package:cinescope/cubits/theme_cubit/theme_state.dart';
import 'package:cinescope/features/auth/data/repos/auth_repo.dart';
import 'package:cinescope/features/auth/presentation/manager/auth_cubit.dart';
import 'package:cinescope/features/auth/presentation/views/splash_view.dart';
import 'package:cinescope/features/movies/data/repos/movies_repo.dart';
import 'package:cinescope/features/movies/presentation/manager/browse/browse_cubit.dart';
import 'package:cinescope/features/movies/presentation/manager/detail/detail_cubit.dart';
import 'package:cinescope/features/movies/presentation/manager/home/home_cubit.dart';
import 'package:cinescope/features/movies/presentation/manager/search/search_cubit.dart';
import 'package:cinescope/features/recommendation/data/repos/recommendation_repo.dart';
import 'package:cinescope/features/recommendation/presentation/manager/recommendation_cubit.dart';
import 'package:cinescope/features/watchlist/data/repos/watchlist_repo.dart';
import 'package:cinescope/features/watchlist/presentation/manager/watchlist_cubit.dart';
import 'package:cinescope/features/watched/data/repos/watched_repo.dart';
import 'package:cinescope/features/watched/presentation/manager/watched_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Root widget: provides all Cubits and configures [MaterialApp].
class CineScopeApp extends StatelessWidget {
  const CineScopeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = AuthRepo();
    final prefsService = PrefsService();
    final apiService = ApiService();
    final moviesRepo = MoviesRepo(apiService);
    final watchlistRepo = WatchlistRepo();
    final watchedRepo = WatchedRepo();
    final recommendationRepo = RecommendationRepo();

    final userId = FirebaseAuth.instance.currentUser?.uid ?? '';

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthCubit(authRepo, prefsService),
        ),
        BlocProvider(
          create: (_) => ThemeCubit(prefsService)..loadTheme(),
        ),
        BlocProvider(
          create: (_) => WatchlistCubit(watchlistRepo, userId),
        ),
        BlocProvider(
          create: (_) => WatchedCubit(watchedRepo)..loadWatched(),
        ),
        BlocProvider(
          create: (_) => HomeCubit(moviesRepo),
        ),
        BlocProvider(
          create: (_) => BrowseCubit(moviesRepo)..loadBrowseData(),
        ),
        BlocProvider(
          create: (_) => SearchCubit(moviesRepo),
        ),
        BlocProvider(
          create: (_) => DetailCubit(moviesRepo),
        ),
        BlocProvider(
          create: (_) => RecommendationCubit(recommendationRepo),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          final isDarkMode =
              themeState is ThemeLoaded ? themeState.isDarkMode : true;

          return MaterialApp(
            title: 'CineScope',
            theme: isDarkMode ? cineScopeTheme : cineScopeLightTheme,
            debugShowCheckedModeBanner: false,
            home: const SplashView(),
          );
        },
      ),
    );
  }
}
