import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/presentation/detail_screen.dart';
import 'package:flutter/material.dart';

/// Watched movies — layout only in Phase 7A; data wired via SharedPreferences in 7B.
class WatchedScreen extends StatelessWidget {
  const WatchedScreen({super.key});

  /// Sample row layout for Phase 7B — not shown until data exists.
  static const List<Movie> _previewMovies = [];

  void _openDetail(BuildContext context, int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(movieId: movieId)),
    );
  }

  String _yearFromDate(String releaseDate) {
    if (releaseDate.length >= 4) return releaseDate.substring(0, 4);
    return releaseDate;
  }

  @override
  Widget build(BuildContext context) {
    if (_previewMovies.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle_outline,
                size: 64,
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.6),
              ),
              const SizedBox(height: 16),
              const Text(
                'No watched movies yet',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                'Mark movies from your watchlist',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _previewMovies.length,
      itemBuilder: (context, index) {
        final movie = _previewMovies[index];
        final posterUrl =
            '${ApiConstants.imageBase}${ApiConstants.posterSize}${movie.posterPath}';

        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: CachedNetworkImage(
                imageUrl: posterUrl,
                width: 50,
                height: 75,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const SizedBox(
                  width: 50,
                  height: 75,
                  child: Icon(Icons.movie),
                ),
              ),
            ),
            title: Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(_yearFromDate(movie.releaseDate)),
            trailing: PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'remove') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Coming soon')),
                  );
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'remove', child: Text('Remove from Watched')),
              ],
            ),
            onTap: () => _openDetail(context, movie.id),
          ),
        );
      },
    );
  }
}
