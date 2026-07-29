import 'package:cinescope/features/movies/data/movie_repository.dart';
import 'package:cinescope/features/movies/logic/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages trending and popular movies for the home screen.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeInitial());

  final MovieRepository _repository;

  /// Fetches trending and popular movies from TMDB.
  Future<void> fetchHomeData() async {
    emit(const HomeLoading());
    try {
      final results = await Future.wait([
        _repository.getTrending(),
        _repository.getPopular(),
      ]);
      emit(HomeLoaded(
        trending: results[0],
        popular: results[1],
      ));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
