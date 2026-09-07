import 'package:cinescope/features/recommendation/data/repos/recommendation_repo.dart';
import 'package:cinescope/features/recommendation/presentation/manager/recommendation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the Staff Pick recommendation from the bonus Express backend.
class RecommendationCubit extends Cubit<RecommendationState> {
  RecommendationCubit(this._recommendationRepo)
      : super(const RecommendationInitial());

  final RecommendationRepo _recommendationRepo;

  /// Fetches the daily movie recommendation from Render.
  Future<void> fetchRecommendation() async {
    try {
      final data = await _recommendationRepo.getRecommendation();
      emit(RecommendationLoaded(data));
    } catch (e) {
      emit(const RecommendationError());
    }
  }
}
