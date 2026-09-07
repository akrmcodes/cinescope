import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:equatable/equatable.dart';

sealed class BrowseState extends Equatable {
  const BrowseState();

  @override
  List<Object?> get props => [];
}

class BrowseInitial extends BrowseState {
  const BrowseInitial();
}

class BrowseLoading extends BrowseState {
  const BrowseLoading();
}

class BrowseLoaded extends BrowseState {
  const BrowseLoaded({
    required this.movies,
    required this.selectedGenre,
    required this.sortBy,
  });

  final List<Movie> movies;
  final String selectedGenre;
  final String sortBy;

  @override
  List<Object?> get props => [movies, selectedGenre, sortBy];
}

class BrowseError extends BrowseState {
  const BrowseError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
