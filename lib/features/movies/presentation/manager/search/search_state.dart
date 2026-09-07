import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:equatable/equatable.dart';

/// States for [SearchCubit].
sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

/// Before the user types a search query.
class SearchInitial extends SearchState {
  const SearchInitial();
}

/// Search results are loading.
class SearchLoading extends SearchState {
  const SearchLoading();
}

/// Search returned one or more movies.
class SearchLoaded extends SearchState {
  const SearchLoaded(this.results);

  final List<Movie> results;

  @override
  List<Object?> get props => [results];
}

/// Search completed with no matching movies.
class SearchEmpty extends SearchState {
  const SearchEmpty();
}

/// Search request failed.
class SearchError extends SearchState {
  const SearchError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
