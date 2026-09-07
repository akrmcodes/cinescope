import 'package:cinescope/features/movies/data/repos/movies_repo.dart';
import 'package:cinescope/features/movies/presentation/manager/detail/detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages full movie details for the detail screen.
class DetailCubit extends Cubit<DetailState> {
  DetailCubit(this._repository) : super(const DetailInitial());

  final MoviesRepo _repository;

  /// Fetches full details for a single movie by TMDB id.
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
