import 'package:equatable/equatable.dart';

/// States for [RecommendationCubit].
sealed class RecommendationState extends Equatable {
  const RecommendationState();

  @override
  List<Object?> get props => [];
}

/// Before the Staff Pick recommendation is fetched.
class RecommendationInitial extends RecommendationState {
  const RecommendationInitial();
}

/// Staff Pick recommendation loaded from the bonus backend.
class RecommendationLoaded extends RecommendationState {
  const RecommendationLoaded(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props => [data];
}

/// Failed to load the Staff Pick recommendation.
class RecommendationError extends RecommendationState {
  const RecommendationError();
}
