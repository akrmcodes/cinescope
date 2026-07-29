import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/watchlist/data/watchlist_service.dart';
import 'package:cinescope/features/watchlist/logic/watchlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the user's saved watchlist in Firestore.
class WatchlistCubit extends Cubit<WatchlistState> {
  WatchlistCubit(this._watchlistService, this._userId)
      : super(const WatchlistInitial());

  final WatchlistService _watchlistService;
  final String _userId;

  /// Loads all watchlist movies from Firestore.
  Future<void> loadWatchlist() async {
    try {
      final movies = await _watchlistService.getWatchlist(_userId).first;
      emit(WatchlistLoaded(movies));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  /// Adds a movie and reloads the watchlist.
  Future<void> addMovie(Movie movie) async {
    try {
      await _watchlistService.addMovie(_userId, movie);
      await loadWatchlist();
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  /// Removes a movie and reloads the watchlist.
  Future<void> removeMovie(int movieId) async {
    try {
      await _watchlistService.removeMovie(_userId, movieId);
      await loadWatchlist();
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  /// Returns true if the movie is already in the watchlist.
  bool isInWatchlist(int movieId) {
    final currentState = state;
    if (currentState is WatchlistLoaded) {
      return currentState.movies.any((movie) => movie.id == movieId);
    }
    return false;
  }
}
