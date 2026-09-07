import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:equatable/equatable.dart';

sealed class WatchedState extends Equatable {
  const WatchedState();

  @override
  List<Object?> get props => [];
}

class WatchedInitial extends WatchedState {
  const WatchedInitial();
}

class WatchedLoaded extends WatchedState {
  const WatchedLoaded(this.movies);

  final List<Movie> movies;

  @override
  List<Object?> get props => [movies];
}

class WatchedError extends WatchedState {
  const WatchedError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
