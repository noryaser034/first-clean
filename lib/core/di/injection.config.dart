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
import 'package:first_clean/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i458;
import 'package:first_clean/features/auth/data/repositories/auth_repository_impl.dart'
    as _i202;
import 'package:first_clean/features/auth/domain/repositories/auth_repository.dart'
    as _i517;
import 'package:first_clean/features/auth/domain/usecases/login.dart' as _i500;
import 'package:first_clean/features/auth/domain/usecases/logout.dart' as _i540;
import 'package:first_clean/features/auth/domain/usecases/register.dart'
    as _i913;
import 'package:first_clean/features/auth/domain/usecases/restore_session.dart'
    as _i545;
import 'package:first_clean/features/auth/presentation/cubits/auth_cubit.dart'
    as _i359;
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart'
    as _i585;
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
    gh.lazySingleton<_i509.AuthInterceptor>(
      () => _i509.AuthInterceptor(gh<_i576.TokenStorage>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i509.AuthInterceptor>(),
        gh<_i1071.UnauthorizedInterceptor>(),
      ),
    );
    gh.lazySingleton<_i458.AuthRemoteDataSource>(
      () => _i458.AuthRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i517.AuthRepository>(
      () => _i202.AuthRepositoryImpl(
        gh<_i458.AuthRemoteDataSource>(),
        gh<_i576.TokenStorage>(),
      ),
    );
    gh.factory<_i500.Login>(() => _i500.Login(gh<_i517.AuthRepository>()));
    gh.factory<_i540.Logout>(() => _i540.Logout(gh<_i517.AuthRepository>()));
    gh.factory<_i913.Register>(
      () => _i913.Register(gh<_i517.AuthRepository>()),
    );
    gh.factory<_i545.RestoreSession>(
      () => _i545.RestoreSession(gh<_i517.AuthRepository>()),
    );
    gh.factory<_i359.AuthCubit>(
      () => _i359.AuthCubit(gh<_i500.Login>(), gh<_i913.Register>()),
    );
    gh.lazySingleton<_i585.SessionCubit>(
      () => _i585.SessionCubit(
        gh<_i545.RestoreSession>(),
        gh<_i540.Logout>(),
        gh<_i988.SessionExpiry>(),
      ),
    );
    gh.lazySingleton<_i583.GoRouter>(
      () => registerModule.router(gh<_i585.SessionCubit>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i430.RegisterModule {}
