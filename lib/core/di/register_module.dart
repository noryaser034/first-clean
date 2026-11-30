import 'package:dio/dio.dart';
import 'package:first_clean/core/network/auth_interceptor.dart';
import 'package:first_clean/core/network/bare_dio.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/core/network/refresh_interceptor.dart';
import 'package:first_clean/core/router/app_router.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @bareDio
  @lazySingleton
  Dio get bareDioClient => DioFactory.create([]);

  @lazySingleton
  Dio dio(AuthInterceptor auth, RefreshInterceptor refresh) =>
      DioFactory.create([auth, refresh]);

  @lazySingleton
  GoRouter router(SessionCubit session) => AppRouter.create(session);
}
