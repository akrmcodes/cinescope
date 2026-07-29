import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/core/widgets/movie_card.dart';
import 'package:cinescope/features/movies/logic/search/search_cubit.dart';
import 'package:cinescope/features/movies/logic/search/search_state.dart';
import 'package:cinescope/features/movies/presentation/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Search movies with debounced TMDB queries.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openDetail(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(movieId: movieId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Search for movies...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (query) =>
                  context.read<SearchCubit>().search(query),
            ),
          ),
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                if (state is SearchInitial) {
                  return const Center(
                    child: Text('Search for your favorite movies'),
                  );
                }
                if (state is SearchLoading) {
                  return const LoadingIndicator();
                }
                if (state is SearchEmpty) {
                  return const Center(child: Text('No movies found'));
                }
                if (state is SearchError) {
                  return ErrorView(
                    message: state.message,
                    onRetry: () => context
                        .read<SearchCubit>()
                        .search(_controller.text),
                  );
                }
                if (state is SearchLoaded) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: state.results.length,
                    itemBuilder: (context, index) {
                      final movie = state.results[index];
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
      ),
    );
  }
}
