import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  const Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.rating,
    required this.releaseDate,
    required this.overview,
    this.genreIds = const [],
  });

  final int id;
  final String title;
  final String posterPath;
  final double rating;
  final String releaseDate;
  final String overview;

  final List<int> genreIds;

  factory Movie.fromJson(Map<String, dynamic> json) {
    final rawGenreIds = json['genre_ids'] as List<dynamic>? ?? [];
    return Movie(
      id: json['id'] as int,
      title: json['title'] as String,
      posterPath: json['poster_path'] ?? '',
      rating: (json['vote_average'] ?? 0).toDouble(),
      releaseDate: json['release_date'] ?? 'Unknown',
      overview: json['overview'] ?? '',
      genreIds: rawGenreIds.map((id) => id as int).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'poster_path': posterPath,
      'vote_average': rating,
      'release_date': releaseDate,
      'overview': overview,
      if (genreIds.isNotEmpty) 'genre_ids': genreIds,
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    posterPath,
    rating,
    releaseDate,
    overview,
    genreIds,
  ];
}
