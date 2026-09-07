import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/presentation/views/detail_view.dart';
import 'package:cinescope/features/watched/presentation/manager/watched_cubit.dart';
import 'package:cinescope/features/watchlist/presentation/manager/watchlist_cubit.dart';
import 'package:cinescope/features/watchlist/presentation/manager/watchlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Watchlist tab — saved movies with overflow menu.
class WatchlistView extends StatefulWidget {
  const WatchlistView({super.key});

  @override
  State<WatchlistView> createState() => _WatchlistViewState();
}

class _WatchlistViewState extends State<WatchlistView> {
  @override
  void initState() {
    super.initState();
    context.read<WatchlistCubit>().loadWatchlist();
  }

  void _openDetail(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailView(movieId: movieId)),
    );
  }

  String _year(String releaseDate) {
    if (releaseDate.length >= 4) return releaseDate.substring(0, 4);
    return releaseDate;
  }

  void _removeMovie(Movie movie) {
    context.read<WatchlistCubit>().removeMovie(movie.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${movie.title} removed from watchlist')),
    );
  }

  Future<void> _markAsWatched(Movie movie) async {
    await context.read<WatchedCubit>().addMovie(movie);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${movie.title} marked as watched')),
    );
  }

  void _handleMenu(String action, Movie movie) {
    switch (action) {
      case 'details':
        _openDetail(movie.id);
      case 'remove':
        _removeMovie(movie);
      case 'watched':
        _markAsWatched(movie);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistCubit, WatchlistState>(
      builder: (context, state) {
        if (state is WatchlistInitial) {
          return const LoadingIndicator();
        }
        if (state is WatchlistError) {
          return ErrorView(
            message: state.message,
            onRetry: () => context.read<WatchlistCubit>().loadWatchlist(),
          );
        }
        if (state is WatchlistLoaded) {
          if (state.movies.isEmpty) {
            return const Center(child: Text('Your watchlist is empty'));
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
                  subtitle: Text(_year(movie.releaseDate)),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) => _handleMenu(value, movie),
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'details',
                        child: Text('View Details'),
                      ),
                      PopupMenuItem(
                        value: 'remove',
                        child: Text('Remove from Watchlist'),
                      ),
                      PopupMenuItem(
                        value: 'watched',
                        child: Text('Mark as Watched'),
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
