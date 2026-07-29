import 'package:cinescope/features/movies/data/models/movie_detail.dart';
import 'package:equatable/equatable.dart';

/// States for [DetailCubit].
sealed class DetailState extends Equatable {
  const DetailState();

  @override
  List<Object?> get props => [];
}

/// Before movie details are fetched.
class DetailInitial extends DetailState {
  const DetailInitial();
}

/// Movie details are loading.
class DetailLoading extends DetailState {
  const DetailLoading();
}

/// Movie details loaded successfully.
class DetailLoaded extends DetailState {
  const DetailLoaded(this.detail);

  final MovieDetail detail;

  @override
  List<Object?> get props => [detail];
}

/// Failed to load movie details.
class DetailError extends DetailState {
  const DetailError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
