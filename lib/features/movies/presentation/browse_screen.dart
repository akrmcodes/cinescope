import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/core/widgets/movie_card.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/logic/home/home_cubit.dart';
import 'package:cinescope/features/movies/logic/home/home_state.dart';
import 'package:cinescope/features/movies/presentation/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Browse movies with genre chips and sort dropdown (filters wired in Phase 7B).
class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  static const _genres = ['All', 'Action', 'Comedy', 'Drama', 'Sci-Fi', 'Horror'];

  String _selectedGenre = 'All';
  String _sortBy = 'Popular';

  @override
  void initState() {
    super.initState();
    final homeState = context.read<HomeCubit>().state;
    if (homeState is! HomeLoaded) {
      context.read<HomeCubit>().fetchHomeData();
    }
  }

  void _openDetail(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(movieId: movieId)),
    );
  }

  List<Movie> _sortedMovies(List<Movie> movies) {
    final sorted = List<Movie>.from(movies);
    if (_sortBy == 'Top Rated') {
      sorted.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return sorted;
  }

  @override
  Widget build(BuildContext context) {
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
                selected: _selectedGenre == genre,
                onSelected: (_) => setState(() => _selectedGenre = genre),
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
                value: _sortBy,
                items: const [
                  DropdownMenuItem(value: 'Popular', child: Text('Popular')),
                  DropdownMenuItem(value: 'Top Rated', child: Text('Top Rated')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _sortBy = value);
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading || state is HomeInitial) {
                return const LoadingIndicator();
              }
              if (state is HomeError) {
                return ErrorView(
                  message: state.message,
                  onRetry: () => context.read<HomeCubit>().fetchHomeData(),
                );
              }
              if (state is HomeLoaded) {
                final movies = _sortedMovies(state.popular);
                if (movies.isEmpty) {
                  return const Center(child: Text('No movies found'));
                }
                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return MovieCard(
                      movie: movie,
                      onTap: () => _openDetail(movie.id),
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
