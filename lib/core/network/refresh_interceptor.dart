import 'package:dio/dio.dart';
import 'package:first_clean/core/network/auth_header.dart';
import 'package:first_clean/core/network/bare_dio.dart';
import 'package:first_clean/core/network/session_refresher.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RefreshInterceptor extends Interceptor {
  RefreshInterceptor(this._refresher, @bareDio this._dio);

  final SessionRefresher _refresher;
  final Dio _dio;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final rejectedToken = AuthHeader.tokenOf(err.requestOptions.headers);
    if (err.response?.statusCode != 401 || rejectedToken == null) {
      return handler.next(err);
    }
    try {
      final token = await _refresher.refresh(rejectedToken);
      if (token == null) return handler.next(err);
      handler.resolve(await _retry(err.requestOptions, token));
    } on DioException catch (error) {
      handler.next(error);
    } on Exception {
      handler.next(err);
    }
  }

  Future<Response<dynamic>> _retry(RequestOptions request, String token) {
    request.headers[AuthHeader.name] = AuthHeader.of(token);
    return _dio.fetch<dynamic>(request);
  }
}
