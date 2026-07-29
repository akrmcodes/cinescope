import 'package:cinescope/core/services/api_constants.dart';
import 'package:dio/dio.dart';

/// Fetches the Staff Pick recommendation from the bonus Express backend.
class BackendService {
  BackendService() : _dio = Dio(BaseOptions(baseUrl: ApiConstants.backendBaseUrl));

  final Dio _dio;

  static const Map<String, dynamic> _fallbackRecommendation = {
    'title': 'Inception',
    'reason': 'A mind-bending masterpiece by Christopher Nolan.',
    'movieId': 27205,
    'posterPath': '/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg',
    'rating': 8.4,
  };

  /// Returns the recommendation map, or a hardcoded fallback if the backend fails.
  Future<Map<String, dynamic>> getRecommendation() async {
    try {
      final response = await _dio.get('/api/recommendation');
      return response.data['recommendation'] as Map<String, dynamic>;
    } catch (_) {
      return _fallbackRecommendation;
    }
  }
}
