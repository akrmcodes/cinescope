import 'dart:convert';

import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Local storage for watched movies via SharedPreferences.
class WatchedService {
  static const String _watchedKey = 'watchedMovies';

  /// Returns all movies the user has marked as watched.
  Future<List<Movie>> getWatchedMovies() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_watchedKey) ?? [];
    return rawList
        .map((item) => Movie.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList();
  }

  /// Saves a movie to the watched list (skips duplicates).
  Future<void> addMovie(Movie movie) async {
    final movies = await getWatchedMovies();
    if (movies.any((m) => m.id == movie.id)) return;
    movies.add(movie);
    await _saveMovies(movies);
  }

  /// Removes a movie from the watched list.
  Future<void> removeMovie(int movieId) async {
    final movies = await getWatchedMovies();
    movies.removeWhere((m) => m.id == movieId);
    await _saveMovies(movies);
  }

  Future<void> _saveMovies(List<Movie> movies) async {
    final prefs = await SharedPreferences.getInstance();
    final rawList =
        movies.map((movie) => jsonEncode(movie.toJson())).toList();
    await prefs.setStringList(_watchedKey, rawList);
  }
}
