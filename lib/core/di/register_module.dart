import 'package:dio/dio.dart';
import 'package:first_clean/core/network/auth_interceptor.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/core/network/unauthorized_interceptor.dart';
import 'package:first_clean/core/router/app_router.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @lazySingleton
  Dio dio(AuthInterceptor auth, UnauthorizedInterceptor unauthorized) =>
      DioFactory.create([auth, unauthorized]);

  @lazySingleton
  GoRouter router(SessionCubit session) => AppRouter.create(session);
}
