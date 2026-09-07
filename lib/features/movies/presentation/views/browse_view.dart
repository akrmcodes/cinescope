import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/core/widgets/movie_card.dart';
import 'package:cinescope/features/movies/presentation/manager/browse/browse_cubit.dart';
import 'package:cinescope/features/movies/presentation/manager/browse/browse_state.dart';
import 'package:cinescope/features/movies/presentation/views/detail_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Browse movies with working genre filters and sort dropdown.
class BrowseView extends StatefulWidget {
  const BrowseView({super.key});

  @override
  State<BrowseView> createState() => _BrowseViewState();
}

class _BrowseViewState extends State<BrowseView> {
  static const _genres = [
    'All',
    'Action',
    'Comedy',
    'Drama',
    'Sci-Fi',
    'Horror',
  ];

  @override
  void initState() {
    super.initState();
    final state = context.read<BrowseCubit>().state;
    if (state is! BrowseLoaded) {
      context.read<BrowseCubit>().loadBrowseData();
    }
  }

  void _openDetail(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailView(movieId: movieId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BrowseCubit, BrowseState>(
      builder: (context, state) {
        final selectedGenre =
            state is BrowseLoaded ? state.selectedGenre : 'All';
        final sortBy = state is BrowseLoaded ? state.sortBy : 'Popular';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _genres.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final genre = _genres[index];
                  return FilterChip(
                    label: Text(genre),
                    selected: selectedGenre == genre,
                    onSelected: (_) {
                      context.read<BrowseCubit>().setGenre(genre);
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Row(
                children: [
                  Text(
                    'Sort by',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(width: 12),
                  DropdownButton<String>(
                    value: sortBy,
                    items: const [
                      DropdownMenuItem(
                        value: 'Popular',
                        child: Text('Popular'),
                      ),
                      DropdownMenuItem(
                        value: 'Top Rated',
                        child: Text('Top Rated'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        context.read<BrowseCubit>().setSort(value);
                      }
                    },
                  ),
                ],
              ),
            ),
            Expanded(child: _buildBody(context, state)),
          ],
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, BrowseState state) {
    if (state is BrowseLoading || state is BrowseInitial) {
      return const LoadingIndicator();
    }
    if (state is BrowseError) {
      return ErrorView(
        message: state.message,
        onRetry: () => context.read<BrowseCubit>().loadBrowseData(),
      );
    }
    if (state is BrowseLoaded) {
      if (state.movies.isEmpty) {
        return Center(
          child: Text(
            'No ${state.selectedGenre} movies found',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        );
      }
      return GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: state.movies.length,
        itemBuilder: (context, index) {
          final movie = state.movies[index];
          return MovieCard(
            movie: movie,
            onTap: () => _openDetail(movie.id),
          );
        },
      );
    }
    return const SizedBox.shrink();
  }
}
