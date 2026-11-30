import 'package:dio/dio.dart';
import 'package:first_clean/core/network/auth_header.dart';
import 'package:first_clean/core/session/token_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenStorage);

  final TokenStorage _tokenStorage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _tokenStorage.read();
      if (token != null) {
        options.headers[AuthHeader.name] = AuthHeader.of(token);
      }
    } on Exception catch (error) {
      return handler.reject(
        DioException(requestOptions: options, error: error),
      );
    }
    handler.next(options);
  }
}
