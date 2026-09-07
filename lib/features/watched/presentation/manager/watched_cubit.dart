import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/watched/data/watched_service.dart';
import 'package:cinescope/features/watched/logic/watched_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages movies marked as watched (stored locally in SharedPreferences).
class WatchedCubit extends Cubit<WatchedState> {
  WatchedCubit(this._watchedService) : super(const WatchedInitial());

  final WatchedService _watchedService;

  /// Loads all watched movies from SharedPreferences.
  Future<void> loadWatched() async {
    try {
      final movies = await _watchedService.getWatchedMovies();
      emit(WatchedLoaded(movies));
    } catch (e) {
      emit(WatchedError(e.toString()));
    }
  }

  /// Marks a movie as watched and reloads the list.
  Future<void> addMovie(Movie movie) async {
    try {
      await _watchedService.addMovie(movie);
      await loadWatched();
    } catch (e) {
      emit(WatchedError(e.toString()));
    }
  }

  /// Removes a movie from the watched list and reloads.
  Future<void> removeMovie(int movieId) async {
    try {
      await _watchedService.removeMovie(movieId);
      await loadWatched();
    } catch (e) {
      emit(WatchedError(e.toString()));
    }
  }

  /// Returns true if the movie is in the watched list.
  bool isWatched(int movieId) {
    final currentState = state;
    if (currentState is WatchedLoaded) {
      return currentState.movies.any((movie) => movie.id == movieId);
    }
    return false;
  }
}
