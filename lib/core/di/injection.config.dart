// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:first_clean/core/di/register_module.dart' as _i430;
import 'package:first_clean/core/network/auth_interceptor.dart' as _i509;
import 'package:first_clean/core/network/unauthorized_interceptor.dart'
    as _i1071;
import 'package:first_clean/core/session/session_expiry.dart' as _i988;
import 'package:first_clean/core/session/token_storage.dart' as _i576;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:go_router/go_router.dart' as _i583;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i988.SessionExpiry>(() => _i988.SessionExpiry());
    gh.lazySingleton<_i576.TokenStorage>(
      () => _i576.TokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i1071.UnauthorizedInterceptor>(
      () => _i1071.UnauthorizedInterceptor(
        gh<_i576.TokenStorage>(),
        gh<_i988.SessionExpiry>(),
      ),
    );
    gh.lazySingleton<_i583.GoRouter>(
      () => registerModule.router(gh<_i988.SessionExpiry>()),
    );
    gh.lazySingleton<_i509.AuthInterceptor>(
      () => _i509.AuthInterceptor(gh<_i576.TokenStorage>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i509.AuthInterceptor>(),
        gh<_i1071.UnauthorizedInterceptor>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i430.RegisterModule {}
