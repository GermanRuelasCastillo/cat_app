import 'package:cat_app/core/constants/api_constants.dart';
import 'package:dio/dio.dart';

class HttpClient {
  final Dio dio;

  HttpClient({Dio? dio})
    : dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: ApiConstants.baseUrl,
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 30),
              headers: {
                'Content-Type': 'application/json',
                ApiConstants.apiKeyHeader: ApiConstants.apiKey,
              },
            ),
          ) {
    _setupInterceptors();
  }

  void _setupInterceptors() {
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );
  }
}
