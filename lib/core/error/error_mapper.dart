import 'package:dio/dio.dart';
import 'package:first_clean/core/error/api_exception.dart';
import 'package:first_clean/core/error/failure.dart';

abstract final class ErrorMapper {
  static Failure toFailure(Object error) => switch (error) {
    ApiException(:final message, :final code) => _api(message, code),
    DioException() => _fromDio(error),
    _ => const Failure.unexpected(),
  };

  static Failure _fromDio(DioException error) => switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => const Failure.timeout(),
    DioExceptionType.connectionError => const Failure.network(),
    DioExceptionType.badResponse => _fromResponse(error.response),
    _ => const Failure.unexpected(),
  };

  static Failure _fromResponse(Response<dynamic>? response) {
    final status = response?.statusCode ?? 0;
    if (status == 401) return const Failure.unauthorized();
    if (status == 429) return const Failure.tooManyRequests();
    if (status >= 500) return const Failure.server();
    final body = response?.data;
    if (body is String && _isPlainText(response)) return _api(body, null);
    if (body is! Map) return const Failure.unexpected();
    return _api(body['message']?.toString(), body['errorCode']?.toString());
  }

  static bool _isPlainText(Response<dynamic>? response) =>
      response?.headers
          .value(Headers.contentTypeHeader)
          ?.startsWith(Headers.textPlainContentType) ??
      false;

  static Failure _api(String? message, String? code) =>
      message == null || message.isEmpty
      ? const Failure.unexpected()
      : Failure.api(serverMessage: message, code: code);
}
