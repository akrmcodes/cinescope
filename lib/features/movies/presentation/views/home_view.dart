import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinescope/features/recommendation/presentation/manager/recommendation_cubit.dart';
import 'package:cinescope/features/recommendation/presentation/manager/recommendation_state.dart';
import 'package:cinescope/core/services/api_constants.dart';
import 'package:cinescope/core/widgets/error_view.dart';
import 'package:cinescope/core/widgets/loading_indicator.dart';
import 'package:cinescope/core/widgets/movie_card.dart';
import 'package:cinescope/features/movies/presentation/manager/home/home_cubit.dart';
import 'package:cinescope/features/movies/presentation/manager/home/home_state.dart';
import 'package:cinescope/features/movies/presentation/views/detail_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Home tab — trending, popular movies, and Staff Pick.
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().fetchHomeData();
    context.read<RecommendationCubit>().fetchRecommendation();
  }

  void _openDetail(int movieId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailView(movieId: movieId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const LoadingIndicator();
        }
        if (state is HomeError) {
          return ErrorView(
            message: state.message,
            onRetry: () => context.read<HomeCubit>().fetchHomeData(),
          );
        }
        if (state is HomeLoaded) {
          return ListView(
            padding: const EdgeInsets.only(bottom: 16),
            children: [
              const _StaffPickSection(),
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Trending This Week',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 220,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: state.trending.length,
                  itemBuilder: (context, index) {
                    final movie = state.trending[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: SizedBox(
                        width: 130,
                        child: MovieCard(
                          movie: movie,
                          onTap: () => _openDetail(movie.id),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Popular Movies',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: state.popular.length,
                itemBuilder: (context, index) {
                  final movie = state.popular[index];
                  return MovieCard(
                    movie: movie,
                    onTap: () => _openDetail(movie.id),
                  );
                },
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

/// Staff Pick card from the bonus backend (hidden when loading/error).
class _StaffPickSection extends StatelessWidget {
  const _StaffPickSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecommendationCubit, RecommendationState>(
      builder: (context, state) {
        if (state is! RecommendationLoaded) {
          return const SizedBox.shrink();
        }

        final data = state.data;
        final title = data['title'] as String? ?? '';
        final reason = data['reason'] as String? ?? '';
        final posterPath = data['posterPath'] as String? ?? '';
        final posterUrl =
            '${ApiConstants.imageBase}${ApiConstants.posterSize}$posterPath';

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: posterUrl,
                      width: 60,
                      height: 90,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => const SizedBox(
                        width: 60,
                        height: 90,
                        child: Icon(Icons.movie),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Staff Pick',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          reason,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
