import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:equatable/equatable.dart';

/// States for [WatchedCubit].
sealed class WatchedState extends Equatable {
  const WatchedState();

  @override
  List<Object?> get props => [];
}

/// Before watched movies are loaded.
class WatchedInitial extends WatchedState {
  const WatchedInitial();
}

/// Watched movies loaded from SharedPreferences.
class WatchedLoaded extends WatchedState {
  const WatchedLoaded(this.movies);

  final List<Movie> movies;

  @override
  List<Object?> get props => [movies];
}

/// Failed to load or update watched movies.
class WatchedError extends WatchedState {
  const WatchedError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
