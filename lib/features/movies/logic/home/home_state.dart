import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:equatable/equatable.dart';

/// States for [HomeCubit].
sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

/// Before home data is fetched.
class HomeInitial extends HomeState {
  const HomeInitial();
}

/// Trending and popular movies are loading.
class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Trending and popular movies loaded successfully.
class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.trending,
    required this.popular,
  });

  final List<Movie> trending;
  final List<Movie> popular;

  @override
  List<Object?> get props => [trending, popular];
}

/// Failed to load home data.
class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
