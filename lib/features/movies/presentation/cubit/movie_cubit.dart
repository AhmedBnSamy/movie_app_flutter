import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/domain/entities/movie.dart';
import '../../data/domain/repositories/movie_repository.dart';

import 'movie_state.dart';

/// Cubit for managing movie list state and pagination
class MovieListCubit extends Cubit<MovieListState> {
  final MovieRepository repository;

  int _currentPage = 0;
  bool _hasMore = true;
  bool _isLoading = false;

  MovieListCubit({required this.repository}) : super(MovieListInitial());

  /// Fetch movies (initial or refresh)
  Future<void> fetchMovies({bool refresh = false}) async {
    if (_isLoading) return;

    if (refresh) {
      _currentPage = 0;
      _hasMore = true;
      emit(MovieListLoading());
    } else if (state is MovieListInitial) {
      emit(MovieListLoading());
    }

    _isLoading = true;
    final nextPage = _currentPage + 1;

    final result = await repository.fetchMovies(nextPage);

    result.fold(
          (failure) {
        _isLoading = false;
        // Emit error with any cached movies if available
        final cachedMovies = state is MovieListLoaded
            ? (state as MovieListLoaded).movies
            : <Movie>[];
        emit(MovieListError(
          message: failure.message,
          cachedMovies: cachedMovies,
        ));
      },
          (movies) {
        _isLoading = false;
        _currentPage = nextPage;

        // TMDb typically has 500 pages max, but we check if we got fewer movies
        // If we get 0 movies or less than expected, we're at the end
        _hasMore = movies.isNotEmpty && movies.length >= 20;

        emit(MovieListLoaded(
          movies: movies,
          currentPage: _currentPage,
          hasMore: _hasMore,
        ));
      },
    );
  }

  /// Load more movies (pagination)
  Future<void> loadMoreMovies() async {
    if (_isLoading || !_hasMore) return;

    final currentState = state;
    if (currentState is! MovieListLoaded) return;

    emit(MovieListLoadingMore(currentState.movies));
    _isLoading = true;

    final nextPage = _currentPage + 1;
    final result = await repository.fetchMovies(nextPage);

    result.fold(
          (failure) {
        _isLoading = false;
        // Return to previous state with error message
        emit(currentState);
        // Could emit a snackbar event here if using a separate event system
      },
          (newMovies) {
        _isLoading = false;
        _currentPage = nextPage;
        _hasMore = newMovies.isNotEmpty && newMovies.length >= 20;

        final allMovies = [...currentState.movies, ...newMovies];

        emit(MovieListLoaded(
          movies: allMovies,
          currentPage: _currentPage,
          hasMore: _hasMore,
        ));
      },
    );
  }

  /// Refresh movies (pull to refresh)
  Future<void> refreshMovies() async {
    await fetchMovies(refresh: true);
  }

  /// Reset state
  void reset() {
    _currentPage = 0;
    _hasMore = true;
    _isLoading = false;
    emit(MovieListInitial());
  }
}