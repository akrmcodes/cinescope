import 'package:cinescope/features/movies/data/models/movie_detail.dart';
import 'package:equatable/equatable.dart';

sealed class DetailState extends Equatable {
  const DetailState();

  @override
  List<Object?> get props => [];
}

class DetailInitial extends DetailState {
  const DetailInitial();
}

class DetailLoading extends DetailState {
  const DetailLoading();
}

class DetailLoaded extends DetailState {
  const DetailLoaded(this.detail);

  final MovieDetail detail;

  @override
  List<Object?> get props => [detail];
}

class DetailError extends DetailState {
  const DetailError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
