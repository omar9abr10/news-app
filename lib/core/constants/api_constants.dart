class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'newsapi.org';

  /// Get a free key from https://newsapi.org/register then either:
  /// 1) replace the default value below, or
  /// 2) run with: flutter run --dart-define=NEWS_API_KEY=your_key_here
  static const String apiKey = String.fromEnvironment(
    'NEWS_API_KEY',
    defaultValue: 'YOUR_NEWS_API_KEY',
  );
}

class EndPoints {
  EndPoints._();

  static const String sourceApi = '/v2/top-headlines/sources';
  static const String newsApi = '/v2/everything';
}

