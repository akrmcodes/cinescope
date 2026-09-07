import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:equatable/equatable.dart';

sealed class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

class WatchlistInitial extends WatchlistState {
  const WatchlistInitial();
}

class WatchlistLoaded extends WatchlistState {
  const WatchlistLoaded(this.movies);

  final List<Movie> movies;

  @override
  List<Object?> get props => [movies];
}

class WatchlistError extends WatchlistState {
  const WatchlistError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
