/// TMDB API URLs and the developer API key used by [ApiService].
class ApiConstants {
  ApiConstants._();

  /// TMDB REST API base URL (v3).
  static const String baseUrl = 'https://api.themoviedb.org/3';

  /// API Key (v3 auth) from themoviedb.org → Settings → API.
  static const String apiKey = 'a1e85ef0ea3af5c2b62dd47efa87d4cd';

  /// Base URL for TMDB poster and backdrop images.
  static const String imageBase = 'https://image.tmdb.org/t/p/';

  /// Poster image size segment (e.g. w500).
  static const String posterSize = 'w500';

  /// Backdrop image size segment (e.g. w780).
  static const String backdropSize = 'w780';
}
