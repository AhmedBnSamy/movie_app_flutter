class ApiConstants {
  // TODO: Replace with your actual TMDb API key
  // Get it from: https://www.themoviedb.org/settings/api
  static const String apiKey = '4f96cae1b4f68c99ed69afe1041f4517';

  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  // Endpoints
  static const String popularMoviesEndpoint = '/movie/popular';
  static const String movieDetailsEndpoint = '/movie';

  // Cache settings
  static const Duration cacheTTL = Duration(minutes: 15);
}