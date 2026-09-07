import 'package:cinescope/core/services/api_constants.dart';
import 'package:dio/dio.dart';

class RecommendationRepo {
  RecommendationRepo()
    : _dio = Dio(BaseOptions(baseUrl: ApiConstants.backendBaseUrl));

  final Dio _dio;

  Future<Map<String, dynamic>> getRecommendation() async {
    final response = await _dio.get('/api/recommendation');
    return response.data['recommendation'] as Map<String, dynamic>;
  }
}
