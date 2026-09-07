import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:equatable/equatable.dart';

/// States for [BrowseCubit].
sealed class BrowseState extends Equatable {
  const BrowseState();

  @override
  List<Object?> get props => [];
}

/// Before browse data is fetched.
class BrowseInitial extends BrowseState {
  const BrowseInitial();
}

/// Movies are loading from TMDB.
class BrowseLoading extends BrowseState {
  const BrowseLoading();
}

/// Filtered and sorted movies ready to display.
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

/// Failed to load browse data.
class BrowseError extends BrowseState {
  const BrowseError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
