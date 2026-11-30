final class Config {
  const Config._();

  static const baseUrl = 'https://api.themoviedb.org';

  // pass at build time: flutter run --dart-define=TMDB_API_KEY=...
  static const apiKey = String.fromEnvironment('TMDB_API_KEY');

  static const noImage =
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/65/No-Image-Placeholder.svg/1665px-No-Image-Placeholder.svg.png';
}
