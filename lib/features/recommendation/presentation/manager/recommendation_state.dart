import 'package:equatable/equatable.dart';

sealed class RecommendationState extends Equatable {
  const RecommendationState();

  @override
  List<Object?> get props => [];
}

class RecommendationInitial extends RecommendationState {
  const RecommendationInitial();
}

class RecommendationLoaded extends RecommendationState {
  const RecommendationLoaded(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props => [data];
}

class RecommendationError extends RecommendationState {
  const RecommendationError();
}
