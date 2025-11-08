import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/errorlogger.dart';
import '../datasource/movielocaldatasource.dart';
import '../datasource/movieremotedatasource.dart';
import '../domain/entities/movie.dart';
import '../domain/repositories/movie_repository.dart';

/// Implementation of MovieRepository
/// Coordinates between remote and local data sources with error handling
class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;
  final MovieLocalDataSource localDataSource;

  MovieRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Movie>>> fetchMovies(int page) async {
    try {
      // Try to get cached data first
      final cachedMovies = await localDataSource.getCachedMovies(page);
      if (cachedMovies != null && cachedMovies.isNotEmpty) {
        return Right(cachedMovies);
      }

      // Fetch from remote if cache miss or expired
      final movies = await remoteDataSource.fetchPopularMovies(page);

      // Cache the fetched data
      await localDataSource.cacheMovies(page, movies);

      return Right(movies);
    } on ServerException catch (e, stackTrace) {
      await ErrorLogger.logError(
        e,
        stackTrace,
        hint: 'Failed to fetch movies from server',
        extras: {'page': page},
      );
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e, stackTrace) {
      await ErrorLogger.logError(
        e,
        stackTrace,
        hint: 'Network error while fetching movies',
        extras: {'page': page},
      );

      // Try to return cached data even if expired when offline
      try {
        final box = await localDataSource.getCachedMovies(page);
        if (box != null && box.isNotEmpty) {
          return Right(box);
        }
      } catch (_) {}

      return Left(NetworkFailure(e.message));
    } on CacheException catch (e, stackTrace) {
      await ErrorLogger.logError(
        e,
        stackTrace,
        hint: 'Cache error while fetching movies',
        extras: {'page': page},
      );
      return Left(CacheFailure(e.message));
    } catch (e, stackTrace) {
      await ErrorLogger.logError(
        e,
        stackTrace,
        hint: 'Unexpected error while fetching movies',
        extras: {'page': page},
      );
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Movie>> getMovieDetails(int movieId) async {
    try {
      final movie = await remoteDataSource.fetchMovieDetails(movieId);
      return Right(movie);
    } on ServerException catch (e, stackTrace) {
      await ErrorLogger.logError(
        e,
        stackTrace,
        hint: 'Failed to fetch movie details from server',
        extras: {'movieId': movieId},
      );
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e, stackTrace) {
      await ErrorLogger.logError(
        e,
        stackTrace,
        hint: 'Network error while fetching movie details',
        extras: {'movieId': movieId},
      );
      return Left(NetworkFailure(e.message));
    } catch (e, stackTrace) {
      await ErrorLogger.logError(
        e,
        stackTrace,
        hint: 'Unexpected error while fetching movie details',
        extras: {'movieId': movieId},
      );
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }
}