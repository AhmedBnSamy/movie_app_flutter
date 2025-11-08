import 'package:hive/hive.dart';

import '../../../../core/constants/api_constant.dart';
import '../../../../core/error/exception.dart';
import '../models/movie_model.dart';

/// Local data source for caching movies using Hive
class MovieLocalDataSource {
  static const String _boxName = 'movies_cache';

  /// Get cached movies for a specific page
  Future<List<MovieModel>?> getCachedMovies(int page) async {
    try {
      final box = await Hive.openBox<CachedPage>(_boxName);
      final cachedPage = box.get('page_$page');

      if (cachedPage != null) {
        // Check if cache is still valid (TTL)
        if (cachedPage.isValid(ApiConstants.cacheTTL)) {
          return cachedPage.movies;
        } else {
          // Cache expired, delete it
          await box.delete('page_$page');
          return null;
        }
      }
      return null;
    } catch (e) {
      throw CacheException('Failed to get cached movies: ${e.toString()}');
    }
  }

  /// Cache movies for a specific page
  Future<void> cacheMovies(int page, List<MovieModel> movies) async {
    try {
      final box = await Hive.openBox<CachedPage>(_boxName);
      final cachedPage = CachedPage(
        page: page,
        movies: movies,
        timestamp: DateTime.now(),
      );
      await box.put('page_$page', cachedPage);
    } catch (e) {
      throw CacheException('Failed to cache movies: ${e.toString()}');
    }
  }

  /// Clear all cached data
  Future<void> clearCache() async {
    try {
      final box = await Hive.openBox<CachedPage>(_boxName);
      await box.clear();
    } catch (e) {
      throw CacheException('Failed to clear cache: ${e.toString()}');
    }
  }

  /// Check if cache exists for a page
  Future<bool> hasCachedMovies(int page) async {
    try {
      final box = await Hive.openBox<CachedPage>(_boxName);
      return box.containsKey('page_$page');
    } catch (e) {
      return false;
    }
  }
}