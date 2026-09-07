import 'package:cinescope/backend/data/backend_service.dart';
import 'package:cinescope/backend/logic/recommendation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the Staff Pick recommendation from the bonus Express backend.
class RecommendationCubit extends Cubit<RecommendationState> {
  RecommendationCubit(this._backendService) : super(const RecommendationInitial());

  final BackendService _backendService;

  /// Fetches the daily movie recommendation from Render.
  Future<void> fetchRecommendation() async {
    try {
      final data = await _backendService.getRecommendation();
      emit(RecommendationLoaded(data));
    } catch (e) {
      emit(const RecommendationError());
    }
  }
}
