import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/data/models/movie_detail.dart';
import 'package:dio/dio.dart';

/// HTTP client for all TMDB API calls.
class ApiService {
  ApiService() : _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl)) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters = {
            ...options.queryParameters,
            'api_key': ApiConstants.apiKey,
          };
          handler.next(options);
        },
      ),
    );
  }

  final Dio _dio;

  /// Trending movies this week.
  Future<List<Movie>> getTrending() async {
    try {
      final response = await _dio.get('/trending/movie/week');
      final results = response.data['results'] as List;
      return results
          .map((json) => Movie.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException {
      rethrow;
    }
  }

  /// Popular movies (paginated).
  Future<List<Movie>> getPopular({int page = 1}) async {
    try {
      final response = await _dio.get(
        '/movie/popular',
        queryParameters: {'page': page},
      );
      final results = response.data['results'] as List;
      return results
          .map((json) => Movie.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException {
      rethrow;
    }
  }

  /// Search movies by title query.
  Future<List<Movie>> searchMovies(String query) async {
    try {
      final response = await _dio.get(
        '/search/movie',
        queryParameters: {'query': query},
      );
      final results = response.data['results'] as List;
      return results
          .map((json) => Movie.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException {
      rethrow;
    }
  }

  /// Full details for a single movie.
  Future<MovieDetail> getMovieDetail(int id) async {
    try {
      final response = await _dio.get('/movie/$id');
      return MovieDetail.fromJson(response.data as Map<String, dynamic>);
    } on DioException {
      rethrow;
    }
  }
}
