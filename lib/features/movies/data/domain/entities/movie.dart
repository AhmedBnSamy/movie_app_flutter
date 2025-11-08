import 'package:equatable/equatable.dart';

/// Domain entity representing a Movie
class Movie extends Equatable {
  final int id;
  final String title;
  final double voteAverage;
  final String overview;
  final List<String> genreNames;
  final String? posterPath;
  final String? backdropPath;
  final String releaseDate;

  const Movie({
    required this.id,
    required this.title,
    required this.voteAverage,
    required this.overview,
    required this.genreNames,
    this.posterPath,
    this.backdropPath,
    required this.releaseDate,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    voteAverage,
    overview,
    genreNames,
    posterPath,
    backdropPath,
    releaseDate,
  ];
}