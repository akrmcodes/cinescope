import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/watchlist/data/repos/watchlist_repo.dart';
import 'package:cinescope/features/watchlist/presentation/manager/watchlist_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistCubit extends Cubit<WatchlistState> {
  WatchlistCubit(this._watchlistRepo, this._userId)
    : super(const WatchlistInitial());

  final WatchlistRepo _watchlistRepo;
  final String _userId;

  String get _activeUserId => _userId.isNotEmpty
      ? _userId
      : FirebaseAuth.instance.currentUser?.uid ?? '';

  Future<void> loadWatchlist() async {
    try {
      final movies = await _watchlistRepo.getWatchlist(_activeUserId).first;
      emit(WatchlistLoaded(movies));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  Future<void> addMovie(Movie movie) async {
    try {
      await _watchlistRepo.addMovie(_activeUserId, movie);
      await loadWatchlist();
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  Future<void> removeMovie(int movieId) async {
    try {
      await _watchlistRepo.removeMovie(_activeUserId, movieId);
      await loadWatchlist();
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  bool isInWatchlist(int movieId) {
    final currentState = state;
    if (currentState is WatchlistLoaded) {
      return currentState.movies.any((movie) => movie.id == movieId);
    }
    return false;
  }
}
