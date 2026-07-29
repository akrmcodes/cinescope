import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:equatable/equatable.dart';

/// States for [WatchlistCubit].
sealed class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

/// Before the watchlist is loaded.
class WatchlistInitial extends WatchlistState {
  const WatchlistInitial();
}

/// Watchlist movies loaded from Firestore.
class WatchlistLoaded extends WatchlistState {
  const WatchlistLoaded(this.movies);

  final List<Movie> movies;

  @override
  List<Object?> get props => [movies];
}

/// Failed to load or update the watchlist.
class WatchlistError extends WatchlistState {
  const WatchlistError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
