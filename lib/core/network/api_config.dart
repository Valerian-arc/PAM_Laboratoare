/// REST API addresses for variant v4.
abstract final class ApiConfig {
  static const baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v4';

  /// Home page data.
  static const feed = '/feed';

  /// Course Overview page data.
  static const feedDetails = '/feed/details';

  /// The API is hosted on Render's free tier: after a period of inactivity
  /// the first request has to wait for the server to wake up (30-60 s).
  static const timeout = Duration(seconds: 60);
}
