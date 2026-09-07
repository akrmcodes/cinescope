import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/data/models/movie_detail.dart';
import 'package:cinescope/features/movies/presentation/manager/detail/detail_cubit.dart';
import 'package:cinescope/features/movies/presentation/manager/detail/detail_state.dart';
import 'package:cinescope/features/watched/presentation/manager/watched_cubit.dart';
import 'package:cinescope/features/watched/presentation/manager/watched_state.dart';
import 'package:cinescope/features/watchlist/presentation/manager/watchlist_cubit.dart';
import 'package:cinescope/features/watchlist/presentation/manager/watchlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Full movie details with backdrop, genres, watchlist, and watched toggles.
class DetailView extends StatefulWidget {
  const DetailView({super.key, required this.movieId});

  final int movieId;

  @override
  State<DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  @override
  void initState() {
    super.initState();
    context.read<DetailCubit>().fetchDetail(widget.movieId);
    context.read<WatchlistCubit>().loadWatchlist();
    context.read<WatchedCubit>().loadWatched();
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

  String _year(String releaseDate) {
    if (releaseDate.length >= 4) return releaseDate.substring(0, 4);
    return releaseDate;
  }

  Future<void> _toggleWatchlist(MovieDetail detail) async {
    final cubit = context.read<WatchlistCubit>();
    final inList = cubit.isInWatchlist(detail.id);

    if (inList) {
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

  Future<void> _toggleWatched(MovieDetail detail) async {
    final cubit = context.read<WatchedCubit>();
    final watched = cubit.isWatched(detail.id);

    if (watched) {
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

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetailCubit, DetailState>(
      builder: (context, detailState) {
        if (detailState is DetailLoading || detailState is DetailInitial) {
          return const Scaffold(body: LoadingIndicator());
        }
        if (detailState is DetailError) {
          return Scaffold(
            appBar: AppBar(),
            body: ErrorView(
              message: detailState.message,
              onRetry: () =>
                  context.read<DetailCubit>().fetchDetail(widget.movieId),
            ),
          );
        }
        if (detailState is! DetailLoaded) {
          return const Scaffold(body: LoadingIndicator());
        }

        final detail = detailState.detail;
        final backdropUrl =
            '${ApiConstants.imageBase}${ApiConstants.backdropSize}${detail.backdropPath}';

        return BlocBuilder<WatchlistCubit, WatchlistState>(
          builder: (context, _) {
            return BlocBuilder<WatchedCubit, WatchedState>(
              builder: (context, watchedState) {
                final watchlistCubit = context.read<WatchlistCubit>();
                final watchedCubit = context.read<WatchedCubit>();
                final inWatchlist = watchlistCubit.isInWatchlist(detail.id);
                final watched = watchedCubit.isWatched(detail.id);

                return Scaffold(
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
                            tooltip: watched
                                ? 'Remove from Watched'
                                : 'Mark as Watched',
                            onPressed: () => _toggleWatched(detail),
                          ),
                          IconButton(
                            icon: Icon(
                              inWatchlist
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                            ),
                            tooltip: inWatchlist
                                ? 'Remove from Watchlist'
                                : 'Add to Watchlist',
                            onPressed: () => _toggleWatchlist(detail),
                          ),
                        ],
                        flexibleSpace: FlexibleSpaceBar(
                          background: CachedNetworkImage(
                            imageUrl: backdropUrl,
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
                                '${_year(detail.releaseDate)} · ★ ${detail.rating.toStringAsFixed(1)} · ${detail.runtime} min',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                children: detail.genres
                                    .map((g) => Chip(label: Text(g)))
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
      },
    );
  }
}
