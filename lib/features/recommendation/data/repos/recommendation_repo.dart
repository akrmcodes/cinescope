import 'package:cinescope/core/services/api_constants.dart';
import 'package:dio/dio.dart';

/// Fetches the Staff Pick recommendation from the bonus Express backend.
class RecommendationRepo {
  RecommendationRepo()
      : _dio = Dio(BaseOptions(baseUrl: ApiConstants.backendBaseUrl));

  final Dio _dio;

  /// Returns the recommendation map from the backend.
  Future<Map<String, dynamic>> getRecommendation() async {
    final response = await _dio.get('/api/recommendation');
    return response.data['recommendation'] as Map<String, dynamic>;
  }
}
