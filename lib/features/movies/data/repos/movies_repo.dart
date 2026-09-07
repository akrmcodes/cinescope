import 'package:cinescope/core/services/api_service.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/data/models/movie_detail.dart';

/// Delegates TMDB API calls to [ApiService].
class MovieRepository {
  MovieRepository(this._apiService);

  final ApiService _apiService;

  Future<List<Movie>> getTrending() => _apiService.getTrending();

  Future<List<Movie>> getPopular({int page = 1}) =>
      _apiService.getPopular(page: page);

  Future<List<Movie>> searchMovies(String query) =>
      _apiService.searchMovies(query);

  Future<MovieDetail> getMovieDetail(int id) =>
      _apiService.getMovieDetail(id);
}
