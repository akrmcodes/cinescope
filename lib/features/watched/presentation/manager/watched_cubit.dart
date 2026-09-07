import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/watched/data/repos/watched_repo.dart';
import 'package:cinescope/features/watched/presentation/manager/watched_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages movies marked as watched (stored locally in SharedPreferences).
class WatchedCubit extends Cubit<WatchedState> {
  WatchedCubit(this._watchedRepo) : super(const WatchedInitial());

  final WatchedRepo _watchedRepo;

  /// Loads all watched movies from SharedPreferences.
  Future<void> loadWatched() async {
    try {
      final movies = await _watchedRepo.getWatchedMovies();
      emit(WatchedLoaded(movies));
    } catch (e) {
      emit(WatchedError(e.toString()));
    }
  }

  /// Marks a movie as watched and reloads the list.
  Future<void> addMovie(Movie movie) async {
    try {
      await _watchedRepo.addMovie(movie);
      await loadWatched();
    } catch (e) {
      emit(WatchedError(e.toString()));
    }
  }

  /// Removes a movie from the watched list and reloads.
  Future<void> removeMovie(int movieId) async {
    try {
      await _watchedRepo.removeMovie(movieId);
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
