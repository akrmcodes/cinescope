import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/data/models/movie_detail.dart';
import 'package:cinescope/features/movies/logic/detail/detail_cubit.dart';
import 'package:cinescope/features/movies/logic/detail/detail_state.dart';
import 'package:cinescope/features/watchlist/logic/watchlist_cubit.dart';
import 'package:cinescope/features/watchlist/logic/watchlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Full movie details with backdrop, genres, and watchlist toggle.
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.movieId});

  final int movieId;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DetailCubit>().fetchDetail(widget.movieId);
    context.read<WatchlistCubit>().loadWatchlist();
  }

  String _yearFromDate(String releaseDate) {
    if (releaseDate.length >= 4) {
      return releaseDate.substring(0, 4);
    }
    return releaseDate;
  }

  Movie _movieFromDetail(MovieDetail detail) {
    return Movie(
      id: detail.id,
      title: detail.title,
      posterPath: detail.posterPath,
      rating: detail.rating,
      releaseDate: detail.releaseDate,
      overview: detail.overview,
    );
  }

  Future<void> _addToWatchlist(MovieDetail detail) async {
    await context.read<WatchlistCubit>().addMovie(_movieFromDetail(detail));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${detail.title} added to watchlist')),
    );
  }

  Future<void> _removeFromWatchlist(MovieDetail detail) async {
    await context.read<WatchlistCubit>().removeMovie(detail.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${detail.title} removed from watchlist')),
    );
  }

  bool _isInWatchlist(WatchlistState state, int movieId) {
    if (state is WatchlistLoaded) {
      return state.movies.any((movie) => movie.id == movieId);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetailCubit, DetailState>(
      builder: (context, state) {
        if (state is DetailLoading || state is DetailInitial) {
          return const Scaffold(body: LoadingIndicator());
        }
        if (state is DetailError) {
          return Scaffold(
            appBar: AppBar(),
            body: ErrorView(
              message: state.message,
              onRetry: () =>
                  context.read<DetailCubit>().fetchDetail(widget.movieId),
            ),
          );
        }
        if (state is DetailLoaded) {
          return _DetailContent(
            detail: state.detail,
            year: _yearFromDate(state.detail.releaseDate),
            isInWatchlist: (watchlistState) =>
                _isInWatchlist(watchlistState, state.detail.id),
            onAddToWatchlist: () => _addToWatchlist(state.detail),
            onRemoveFromWatchlist: () => _removeFromWatchlist(state.detail),
          );
        }
        return const Scaffold(body: LoadingIndicator());
      },
    );
  }
}

class _DetailContent extends StatelessWidget {
  const _DetailContent({
    required this.detail,
    required this.year,
    required this.isInWatchlist,
    required this.onAddToWatchlist,
    required this.onRemoveFromWatchlist,
  });

  final MovieDetail detail;
  final String year;
  final bool Function(WatchlistState state) isInWatchlist;
  final VoidCallback onAddToWatchlist;
  final VoidCallback onRemoveFromWatchlist;

  String get _backdropUrl =>
      '${ApiConstants.imageBase}${ApiConstants.backdropSize}${detail.backdropPath}';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistCubit, WatchlistState>(
      builder: (context, watchlistState) {
        final inWatchlist = isInWatchlist(watchlistState);

        return Scaffold(
          floatingActionButton: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!inWatchlist)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: FloatingActionButton.small(
                    heroTag: 'add_watchlist',
                    tooltip: 'Add to Watchlist',
                    onPressed: onAddToWatchlist,
                    child: const Icon(Icons.playlist_add),
                  ),
                ),
              FloatingActionButton(
                heroTag: 'watchlist_toggle',
                tooltip: inWatchlist
                    ? 'Remove from Watchlist'
                    : 'Add to Watchlist',
                onPressed: () {
                  if (inWatchlist) {
                    onRemoveFromWatchlist();
                  } else {
                    onAddToWatchlist();
                  }
                },
                child: Icon(
                  inWatchlist ? Icons.bookmark : Icons.bookmark_border,
                ),
              ),
            ],
          ),
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                actions: [
                  if (!inWatchlist)
                    IconButton(
                      icon: const Icon(Icons.playlist_add),
                      tooltip: 'Add to Watchlist',
                      onPressed: onAddToWatchlist,
                    ),
                  IconButton(
                    icon: Icon(
                      inWatchlist ? Icons.bookmark : Icons.bookmark_border,
                    ),
                    tooltip: inWatchlist
                        ? 'Remove from Watchlist'
                        : 'Add to Watchlist',
                    onPressed: () {
                      if (inWatchlist) {
                        onRemoveFromWatchlist();
                      } else {
                        onAddToWatchlist();
                      }
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: CachedNetworkImage(
                    imageUrl: _backdropUrl,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) => const ColoredBox(
                      color: Color(0xFF1E1E1E),
                      child: Icon(Icons.movie, size: 64),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        detail.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$year · ★ ${detail.rating.toStringAsFixed(1)} · ${detail.runtime} min',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: detail.genres
                            .map((genre) => Chip(label: Text(genre)))
                            .toList(),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Synopsis',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        detail.overview,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
