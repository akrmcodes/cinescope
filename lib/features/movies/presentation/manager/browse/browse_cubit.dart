import 'package:cinescope/features/movies/data/models/movie.dart';
import 'package:cinescope/features/movies/data/repos/movies_repo.dart';
import 'package:cinescope/features/movies/presentation/manager/browse/browse_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Loads movies for the Browse tab and applies client-side genre filter + sort.
class BrowseCubit extends Cubit<BrowseState> {
  BrowseCubit(this._repository) : super(const BrowseInitial());

  final MoviesRepo _repository;

  /// TMDB genre IDs used by filter chips.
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

  /// Fetches popular movies, then applies current filter/sort.
  Future<void> loadBrowseData() async {
    emit(const BrowseLoading());
    try {
      _allMovies = await _repository.getPopular();
      emit(_buildLoaded());
    } catch (e) {
      emit(BrowseError(e.toString()));
    }
  }

  /// Updates the active genre filter and re-emits filtered results.
  void setGenre(String genre) {
    _selectedGenre = genre;
    if (_allMovies.isNotEmpty) {
      emit(_buildLoaded());
    }
  }

  /// Updates sort order and re-emits results.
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
