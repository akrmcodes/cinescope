import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/presentation/detail_screen.dart';
import 'package:cinescope/features/watched/logic/watched_cubit.dart';
import 'package:cinescope/features/watched/logic/watched_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Movies the user has marked as watched (stored in SharedPreferences).
class WatchedScreen extends StatefulWidget {
  const WatchedScreen({super.key});

  @override
  State<WatchedScreen> createState() => _WatchedScreenState();
}

class _WatchedScreenState extends State<WatchedScreen> {
  @override
  void initState() {
    super.initState();
    context.read<WatchedCubit>().loadWatched();
  }

  void _openDetail(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(movieId: movieId)),
    );
  }

  String _yearFromDate(String releaseDate) {
    if (releaseDate.length >= 4) return releaseDate.substring(0, 4);
    return releaseDate;
  }

  void _removeMovie(Movie movie) {
    context.read<WatchedCubit>().removeMovie(movie.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${movie.title} removed from watched')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchedCubit, WatchedState>(
      builder: (context, state) {
        if (state is WatchedInitial) {
          return const LoadingIndicator();
        }
        if (state is WatchedError) {
          return ErrorView(
            message: state.message,
            onRetry: () => context.read<WatchedCubit>().loadWatched(),
          );
        }
        if (state is WatchedLoaded) {
          if (state.movies.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 64,
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'No watched movies yet',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap the check icon on a movie detail page',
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
            itemCount: state.movies.length,
            itemBuilder: (context, index) {
              final movie = state.movies[index];
              final posterUrl =
                  '${ApiConstants.imageBase}${ApiConstants.posterSize}${movie.posterPath}';

              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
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
                  title: Text(
                    movie.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(_yearFromDate(movie.releaseDate)),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'remove') _removeMovie(movie);
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'remove',
                        child: Text('Remove from Watched'),
                      ),
                    ],
                  ),
                  onTap: () => _openDetail(movie.id),
                ),
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
