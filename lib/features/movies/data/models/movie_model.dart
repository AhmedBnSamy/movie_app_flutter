import 'package:hive/hive.dart';
import '../domain/entities/movie.dart';

part 'movie_model.g.dart';
/// Data model for Movie with Hive support
@HiveType(typeId: 0)
class MovieModel extends Movie {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final double voteAverage;

  @HiveField(3)
  final String overview;

  @HiveField(4)
  final List<String> genreNames;

  @HiveField(5)
  final String? posterPath;

  @HiveField(6)
  final String? backdropPath;

  @HiveField(7)
  final String releaseDate;

  const MovieModel({
    required this.id,
    required this.title,
    required this.voteAverage,
    required this.overview,
    required this.genreNames,
    this.posterPath,
    this.backdropPath,
    required this.releaseDate,
  }) : super(
    id: id,
    title: title,
    voteAverage: voteAverage,
    overview: overview,
    genreNames: genreNames,
    posterPath: posterPath,
    backdropPath: backdropPath,
    releaseDate: releaseDate,
  );

  /// Create MovieModel from JSON
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    // Map genre IDs to genre names (simplified mapping)
    final List<String> genreNames = _mapGenreIdsToNames(
      List<int>.from(json['genre_ids'] ?? []),
    );

    return MovieModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'Unknown Title',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      overview: json['overview'] as String? ?? 'No description available',
      genreNames: genreNames,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      releaseDate: json['release_date'] as String? ?? '',
    );
  }

  /// Convert MovieModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'vote_average': voteAverage,
      'overview': overview,
      'genre_ids': _mapGenreNamesToIds(genreNames),
      'poster_path': posterPath,
      'backdrop_path': backdropPath,
      'release_date': releaseDate,
    };
  }

  /// Simple genre ID to name mapping
  static List<String> _mapGenreIdsToNames(List<int> genreIds) {
    const genreMap = {
      28: 'Action',
      12: 'Adventure',
      16: 'Animation',
      35: 'Comedy',
      80: 'Crime',
      99: 'Documentary',
      18: 'Drama',
      10751: 'Family',
      14: 'Fantasy',
      36: 'History',
      27: 'Horror',
      10402: 'Music',
      9648: 'Mystery',
      10749: 'Romance',
      878: 'Sci-Fi',
      10770: 'TV Movie',
      53: 'Thriller',
      10752: 'War',
      37: 'Western',
    };

    return genreIds
        .map((id) => genreMap[id] ?? 'Unknown')
        .where((name) => name != 'Unknown')
        .toList();
  }

  /// Map genre names back to IDs (for caching)
  static List<int> _mapGenreNamesToIds(List<String> genreNames) {
    const reverseGenreMap = {
      'Action': 28,
      'Adventure': 12,
      'Animation': 16,
      'Comedy': 35,
      'Crime': 80,
      'Documentary': 99,
      'Drama': 18,
      'Family': 10751,
      'Fantasy': 14,
      'History': 36,
      'Horror': 27,
      'Music': 10402,
      'Mystery': 9648,
      'Romance': 10749,
      'Sci-Fi': 878,
      'TV Movie': 10770,
      'Thriller': 53,
      'War': 10752,
      'Western': 37,
    };

    return genreNames
        .map((name) => reverseGenreMap[name] ?? 0)
        .where((id) => id != 0)
        .toList();
  }
}

/// Cached page model for storing movies with timestamp
@HiveType(typeId: 1)
class CachedPage {
  @HiveField(0)
  final int page;

  @HiveField(1)
  final List<MovieModel> movies;

  @HiveField(2)
  final DateTime timestamp;

  CachedPage({
    required this.page,
    required this.movies,
    required this.timestamp,
  });

  /// Check if cache is still valid (within TTL)
  bool isValid(Duration ttl) {
    return DateTime.now().difference(timestamp) < ttl;
  }
}