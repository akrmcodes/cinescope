import 'dart:async';

import 'package:cinescope/features/movies/data/repos/movies_repo.dart';
import 'package:cinescope/features/movies/presentation/manager/search/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages debounced movie search results.
class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repository) : super(const SearchInitial());

  final MoviesRepo _repository;
  Timer? _debounceTimer;

  /// Searches movies after a 500ms debounce delay.
  void search(String query) {
    _debounceTimer?.cancel();

    if (query.isEmpty) {
      emit(const SearchInitial());
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      emit(const SearchLoading());
      try {
        final results = await _repository.searchMovies(query);
        if (results.isEmpty) {
          emit(const SearchEmpty());
        } else {
          emit(SearchLoaded(results));
        }
      } catch (e) {
        emit(SearchError(e.toString()));
      }
    });
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
