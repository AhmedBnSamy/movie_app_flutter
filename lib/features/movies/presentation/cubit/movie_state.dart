import 'package:equatable/equatable.dart';
import '../../data/domain/entities/movie.dart';

/// States for MovieListCubit
abstract class MovieListState extends Equatable {
  const MovieListState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class MovieListInitial extends MovieListState {}

/// Loading state (initial load)
class MovieListLoading extends MovieListState {}

/// Loading more state (pagination)
class MovieListLoadingMore extends MovieListState {
  final List<Movie> currentMovies;

  const MovieListLoadingMore(this.currentMovies);

  @override
  List<Object?> get props => [currentMovies];
}

/// Success state with movies
class MovieListLoaded extends MovieListState {
  final List<Movie> movies;
  final int currentPage;
  final bool hasMore;

  const MovieListLoaded({
    required this.movies,
    required this.currentPage,
    required this.hasMore,
  });

  @override
  List<Object?> get props => [movies, currentPage, hasMore];

  MovieListLoaded copyWith({
    List<Movie>? movies,
    int? currentPage,
    bool? hasMore,
  }) {
    return MovieListLoaded(
      movies: movies ?? this.movies,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

/// Error state
class MovieListError extends MovieListState {
  final String message;
  final List<Movie> cachedMovies;

  const MovieListError({
    required this.message,
    this.cachedMovies = const [],
  });

  @override
  List<Object?> get props => [message, cachedMovies];
}