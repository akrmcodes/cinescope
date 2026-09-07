import 'package:cinescope/features/recommendation/data/repos/recommendation_repo.dart';
import 'package:cinescope/features/recommendation/presentation/manager/recommendation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecommendationCubit extends Cubit<RecommendationState> {
  RecommendationCubit(this._recommendationRepo)
    : super(const RecommendationInitial());

  final RecommendationRepo _recommendationRepo;

  Future<void> fetchRecommendation() async {
    try {
      final data = await _recommendationRepo.getRecommendation();
      emit(RecommendationLoaded(data));
    } catch (e) {
      emit(const RecommendationError());
    }
  }
}
