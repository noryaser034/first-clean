import 'package:dio/dio.dart';
import 'package:first_clean/core/config/app_config.dart';

abstract final class DioFactory {
  static Dio create(List<Interceptor> interceptors) => Dio(
    BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
    ),
  )..interceptors.addAll(interceptors);
}
