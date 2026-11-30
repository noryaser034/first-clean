import 'package:dio/dio.dart';
import 'package:first_clean/core/network/auth_header.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/core/session/token_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UnauthorizedInterceptor extends Interceptor {
  UnauthorizedInterceptor(this._tokenStorage, this._sessionExpiry);

  final TokenStorage _tokenStorage;
  final SessionExpiry _sessionExpiry;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) await _expire(err.requestOptions);
    handler.next(err);
  }

  Future<void> _expire(RequestOptions request) async {
    try {
      final token = await _tokenStorage.read();
      if (token == null) return;
      if (request.headers[AuthHeader.name] != AuthHeader.of(token)) return;
      await _tokenStorage.clear();
      _sessionExpiry.notifyExpired();
    } on Exception {
      _sessionExpiry.notifyExpired();
    }
  }
}
