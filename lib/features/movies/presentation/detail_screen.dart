import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/data/models/movie_detail.dart';
import 'package:cinescope/features/movies/logic/detail/detail_cubit.dart';
import 'package:cinescope/features/movies/logic/detail/detail_state.dart';
import 'package:cinescope/features/watched/logic/watched_cubit.dart';
import 'package:cinescope/features/watched/logic/watched_state.dart';
import 'package:cinescope/features/watchlist/logic/watchlist_cubit.dart';
import 'package:cinescope/features/watchlist/logic/watchlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Full movie details with backdrop, genres, watchlist, and watched toggles.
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
    context.read<WatchedCubit>().loadWatched();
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

  Future<void> _toggleWatchlist(MovieDetail detail, bool inWatchlist) async {
    final cubit = context.read<WatchlistCubit>();
    if (inWatchlist) {
      await cubit.removeMovie(detail.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${detail.title} removed from watchlist')),
      );
    } else {
      await cubit.addMovie(_movieFromDetail(detail));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${detail.title} added to watchlist')),
      );
    }
  }

  Future<void> _toggleWatched(MovieDetail detail, bool isWatched) async {
    final cubit = context.read<WatchedCubit>();
    if (isWatched) {
      await cubit.removeMovie(detail.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${detail.title} removed from watched')),
      );
    } else {
      await cubit.addMovie(_movieFromDetail(detail));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${detail.title} marked as watched')),
      );
    }
  }

  bool _isInWatchlist(WatchlistState state, int movieId) {
    if (state is WatchlistLoaded) {
      return state.movies.any((movie) => movie.id == movieId);
    }
    return false;
  }

  bool _isWatched(WatchedState state, int movieId) {
    if (state is WatchedLoaded) {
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
            isWatched: (watchedState) =>
                _isWatched(watchedState, state.detail.id),
            onToggleWatchlist: (inWatchlist) =>
                _toggleWatchlist(state.detail, inWatchlist),
            onToggleWatched: (isWatched) =>
                _toggleWatched(state.detail, isWatched),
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
    required this.isWatched,
    required this.onToggleWatchlist,
    required this.onToggleWatched,
  });

  final MovieDetail detail;
  final String year;
  final bool Function(WatchlistState state) isInWatchlist;
  final bool Function(WatchedState state) isWatched;
  final void Function(bool inWatchlist) onToggleWatchlist;
  final void Function(bool isWatched) onToggleWatched;

  String get _backdropUrl =>
      '${ApiConstants.imageBase}${ApiConstants.backdropSize}${detail.backdropPath}';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistCubit, WatchlistState>(
      builder: (context, watchlistState) {
        return BlocBuilder<WatchedCubit, WatchedState>(
          builder: (context, watchedState) {
            final inWatchlist = isInWatchlist(watchlistState);
            final watched = isWatched(watchedState);

            return Scaffold(
              floatingActionButton: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FloatingActionButton.small(
                    heroTag: 'watched_toggle',
                    tooltip: watched ? 'Remove from Watched' : 'Mark as Watched',
                    onPressed: () => onToggleWatched(watched),
                    child: Icon(
                      watched ? Icons.check_circle : Icons.check_circle_outline,
                    ),
                  ),
                  const SizedBox(width: 12),
                  FloatingActionButton(
                    heroTag: 'watchlist_toggle',
                    tooltip: inWatchlist
                        ? 'Remove from Watchlist'
                        : 'Add to Watchlist',
                    onPressed: () => onToggleWatchlist(inWatchlist),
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
                      IconButton(
                        icon: Icon(
                          watched
                              ? Icons.check_circle
                              : Icons.check_circle_outline,
                        ),
                        tooltip:
                            watched ? 'Remove from Watched' : 'Mark as Watched',
                        onPressed: () => onToggleWatched(watched),
                      ),
                      IconButton(
                        icon: Icon(
                          inWatchlist ? Icons.bookmark : Icons.bookmark_border,
                        ),
                        tooltip: inWatchlist
                            ? 'Remove from Watchlist'
                            : 'Add to Watchlist',
                        onPressed: () => onToggleWatchlist(inWatchlist),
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
      },
    );
  }
}
