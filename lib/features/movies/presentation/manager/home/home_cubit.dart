import 'package:cinescope/features/movies/data/repos/movies_repo.dart';
import 'package:cinescope/features/movies/presentation/manager/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeInitial());

  final MoviesRepo _repository;

  Future<void> fetchHomeData() async {
    emit(const HomeLoading());
    try {
      final results = await Future.wait([
        _repository.getTrending(),
        _repository.getPopular(),
      ]);
      emit(HomeLoaded(trending: results[0], popular: results[1]));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
