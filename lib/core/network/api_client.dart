import 'package:dio/dio.dart';

import '../config/app_config.dart';
import '../error/failures.dart';

/// Station API client: returns parsed JSON and reports failures as
/// [ApiFailure] or [NetworkFailure].
class ApiClient {
  ApiClient({required String Function() baseUrl, Dio? dio})
    : dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: AppConfig.connectTimeout,
              receiveTimeout: AppConfig.requestTimeout,
              sendTimeout: AppConfig.requestTimeout,
              contentType: Headers.jsonContentType,
              responseType: ResponseType.json,
            ),
          ) {
    // The address can change at runtime, so it is resolved per request.
    this.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.baseUrl = baseUrl();
          handler.next(options);
        },
      ),
    );
  }

  final Dio dio;

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? query,
  }) => _guard(() => dio.get<Object?>(path, queryParameters: query));

  Future<Map<String, dynamic>> post(String path, {Object? data}) =>
      _guard(() => dio.post<Object?>(path, data: data));

  /// Converts a `DioException` and a non-object body into a [Failure].
  Future<Map<String, dynamic>> _guard(
    Future<Response<Object?>> Function() request,
  ) async {
    final Response<Object?> response;
    try {
      response = await request();
    } on DioException catch (error, stackTrace) {
      Error.throwWithStackTrace(mapError(error), stackTrace);
    }
    return switch (response.data) {
      final Map<String, dynamic> body => body,
      _ => throw ApiFailure(
        'Unexpected response from the station',
        status: response.statusCode,
      ),
    };
  }

  /// Maps a `DioException` to an application failure.
  static Failure mapError(DioException error) {
    final response = error.response;
    if (response == null) {
      return NetworkFailure(_networkMessage(error), cause: error);
    }
    final message = switch (response.data) {
      {'error': final String text} when text.isNotEmpty => text,
      _ => 'Station error (${response.statusCode})',
    };
    return ApiFailure(message, status: response.statusCode, cause: error);
  }

  static String _networkMessage(DioException error) => switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => 'The station did not respond in time',
    _ => 'No connection to the station',
  };
}
