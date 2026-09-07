import 'package:cinescope/features/movies/data/repos/movies_repo.dart';
import 'package:cinescope/features/movies/presentation/manager/detail/detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailCubit extends Cubit<DetailState> {
  DetailCubit(this._repository) : super(const DetailInitial());

  final MoviesRepo _repository;

  Future<void> fetchDetail(int id) async {
    emit(const DetailLoading());
    try {
      final detail = await _repository.getMovieDetail(id);
      emit(DetailLoaded(detail));
    } catch (e) {
      emit(DetailError(e.toString()));
    }
  }
}
