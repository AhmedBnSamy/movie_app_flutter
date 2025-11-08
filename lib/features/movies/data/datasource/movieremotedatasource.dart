import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../core/constants/api_constant.dart';
import '../../../../core/error/exception.dart';
import '../models/movie_model.dart';

/// Remote data source for fetching movies from TMDb API
class MovieRemoteDataSource {
  final http.Client client;

  MovieRemoteDataSource({http.Client? client}) : client = client ?? http.Client();

  /// Fetch popular movies for a specific page
  Future<List<MovieModel>> fetchPopularMovies(int page) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.popularMoviesEndpoint}',
      ).replace(queryParameters: {
        'api_key': ApiConstants.apiKey,
        'page': page.toString(),
        'language': 'en-US',
      });

      final response = await client.get(url).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final results = jsonData['results'] as List;

        return results
            .map((movieJson) => MovieModel.fromJson(movieJson))
            .toList();
      } else if (response.statusCode == 401) {
        throw ServerException('Invalid API key. Please check your TMDb API key.');
      } else if (response.statusCode == 404) {
        throw ServerException('Movies not found.');
      } else {
        throw ServerException('Server error: ${response.statusCode}');
      }
    } on http.ClientException {
      throw NetworkException('No internet connection. Please check your network.');
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException('Failed to fetch movies: ${e.toString()}');
    }
  }

  /// Fetch details for a specific movie
  Future<MovieModel> fetchMovieDetails(int movieId) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.movieDetailsEndpoint}/$movieId',
      ).replace(queryParameters: {
        'api_key': ApiConstants.apiKey,
        'language': 'en-US',
      });

      final response = await client.get(url).timeout(
        const Duration(seconds: 30),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        // Extract genre names from genres array
        final genres = jsonData['genres'] as List? ?? [];
        final genreNames = genres
            .map((genre) => genre['name'] as String)
            .toList();

        // Create a modified JSON with genre_ids for MovieModel
        final modifiedJson = Map<String, dynamic>.from(jsonData);
        modifiedJson['genre_names'] = genreNames;

        return MovieModel.fromJson(modifiedJson);
      } else if (response.statusCode == 404) {
        throw ServerException('Movie not found.');
      } else {
        throw ServerException('Server error: ${response.statusCode}');
      }
    } on http.ClientException {
      throw NetworkException('No internet connection. Please check your network.');
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException('Failed to fetch movie details: ${e.toString()}');
    }
  }
}