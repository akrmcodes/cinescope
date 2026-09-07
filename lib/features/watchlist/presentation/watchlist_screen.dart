import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/core/widgets/movie_card.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/presentation/detail_screen.dart';
import 'package:cinescope/features/watched/logic/watched_cubit.dart';
import 'package:cinescope/features/watchlist/logic/watchlist_cubit.dart';
import 'package:cinescope/features/watchlist/logic/watchlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Watchlist tab — saved movies with overflow menu and swipe-to-remove.
class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  @override
  void initState() {
    super.initState();
    context.read<WatchlistCubit>().loadWatchlist();
  }

  void _openDetail(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(movieId: movieId)),
    );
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

  void _handleMenuAction(String action, Movie movie) {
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
              return Dismissible(
                key: ValueKey(movie.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  color: Colors.red.shade800,
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) => _removeMovie(movie),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 160,
                          child: MovieCard(
                            movie: movie,
                            onTap: () => _openDetail(movie.id),
                          ),
                        ),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (value) => _handleMenuAction(value, movie),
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
                        icon: const Icon(Icons.more_vert),
                      ),
                    ],
                  ),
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
