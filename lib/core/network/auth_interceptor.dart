import 'package:dio/dio.dart';
import 'package:first_clean/core/network/auth_header.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage);

  final SessionStorage _storage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final session = await _storage.read();
      if (session != null) {
        options.headers[AuthHeader.name] = AuthHeader.of(session.accessToken);
      }
    } on Exception catch (error) {
      return handler.reject(
        DioException(requestOptions: options, error: error),
      );
    }
    handler.next(options);
  }
}
