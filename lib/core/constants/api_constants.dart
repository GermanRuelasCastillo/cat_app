class ApiConstants {
  static const String baseUrl = 'https://api.thecatapi.com/v1';
  static const String apiKey =
      'live_99Qe4Ppj34NdplyLW67xCV7Ds0oSLKGgcWWYnSzMJY9C0QOu0HUR4azYxWkyW2nr';

  // Endpoints
  static const String breedsEndpoint = '/breeds';
  static const String imagesEndpoint = '/images';

  // Headers
  static const String apiKeyHeader = 'x-api-key';

  // Query Parameters
  static const String apiKeyParam = 'api_key';
  static const String limitParam = 'limit';
  static const String pageParam = 'page';
}
