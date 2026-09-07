import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/presentation/views/detail_view.dart';
import 'package:cinescope/features/watched/presentation/manager/watched_cubit.dart';
import 'package:cinescope/features/watched/presentation/manager/watched_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Movies the user has marked as watched (stored in SharedPreferences).
class WatchedView extends StatefulWidget {
  const WatchedView({super.key});

  @override
  State<WatchedView> createState() => _WatchedViewState();
}

class _WatchedViewState extends State<WatchedView> {
  @override
  void initState() {
    super.initState();
    context.read<WatchedCubit>().loadWatched();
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
            return const Center(
              child: Text('No watched movies yet'),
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
                  subtitle: Text(_year(movie.releaseDate)),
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
