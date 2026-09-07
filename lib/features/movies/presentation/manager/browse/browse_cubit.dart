import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/data/repos/movies_repo.dart';
import 'package:cinescope/features/movies/presentation/manager/browse/browse_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BrowseCubit extends Cubit<BrowseState> {
  BrowseCubit(this._repository) : super(const BrowseInitial());

  final MoviesRepo _repository;

  static const Map<String, int> genreIds = {
    'Action': 28,
    'Comedy': 35,
    'Drama': 18,
    'Sci-Fi': 878,
    'Horror': 27,
  };

  List<Movie> _allMovies = [];
  String _selectedGenre = 'All';
  String _sortBy = 'Popular';

  Future<void> loadBrowseData() async {
    emit(const BrowseLoading());
    try {
      _allMovies = await _repository.getPopular();
      emit(_buildLoaded());
    } catch (e) {
      emit(BrowseError(e.toString()));
    }
  }

  void setGenre(String genre) {
    _selectedGenre = genre;
    if (_allMovies.isNotEmpty) {
      emit(_buildLoaded());
    }
  }

  void setSort(String sort) {
    _sortBy = sort;
    if (_allMovies.isNotEmpty) {
      emit(_buildLoaded());
    }
  }

  BrowseLoaded _buildLoaded() {
    var movies = List<Movie>.from(_allMovies);

    if (_selectedGenre != 'All') {
      final genreId = genreIds[_selectedGenre];
      if (genreId != null) {
        movies = movies.where((m) => m.genreIds.contains(genreId)).toList();
      }
    }

    if (_sortBy == 'Top Rated') {
      movies.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return BrowseLoaded(
      movies: movies,
      selectedGenre: _selectedGenre,
      sortBy: _sortBy,
    );
  }
}
