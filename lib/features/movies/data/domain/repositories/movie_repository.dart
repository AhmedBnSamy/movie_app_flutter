import 'package:dartz/dartz.dart';
import '../../../../../core/error/failure.dart';
import '../entities/movie.dart';

/// Abstract repository defining movie data operations
abstract class MovieRepository {
  /// Fetch movies for a specific page
  /// Returns Either<Failure, List<Movie>>
  Future<Either<Failure, List<Movie>>> fetchMovies(int page);

  /// Get detailed information for a specific movie
  Future<Either<Failure, Movie>> getMovieDetails(int movieId);
}