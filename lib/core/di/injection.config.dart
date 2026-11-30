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
import 'package:first_clean/core/network/refresh_interceptor.dart' as _i226;
import 'package:first_clean/core/network/session_refresher.dart' as _i571;
import 'package:first_clean/core/session/session_expiry.dart' as _i988;
import 'package:first_clean/core/session/session_storage.dart' as _i453;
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
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart'
    as _i107;
import 'package:first_clean/features/catalog/data/datasources/catalog_remote_data_source.dart'
    as _i242;
import 'package:first_clean/features/catalog/data/repositories/catalog_repository_impl.dart'
    as _i379;
import 'package:first_clean/features/catalog/domain/entities/item.dart'
    as _i1039;
import 'package:first_clean/features/catalog/domain/repositories/catalog_repository.dart'
    as _i902;
import 'package:first_clean/features/catalog/domain/usecases/get_orderable_items.dart'
    as _i287;
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart'
    as _i455;
import 'package:first_clean/features/catalog/presentation/cubits/home_cubit.dart'
    as _i228;
import 'package:first_clean/features/catalog/presentation/cubits/item_selection_cubit.dart'
    as _i67;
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
    gh.factory<_i107.CartCubit>(() => _i107.CartCubit());
    gh.factory<_i228.HomeCubit>(() => _i228.HomeCubit());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i988.SessionExpiry>(() => _i988.SessionExpiry());
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.bareDioClient,
      instanceName: 'bareDio',
    );
    gh.lazySingleton<_i453.SessionStorage>(
      () => _i453.SessionStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i509.AuthInterceptor>(
      () => _i509.AuthInterceptor(gh<_i453.SessionStorage>()),
    );
    gh.lazySingleton<_i571.SessionRefresher>(
      () => _i571.SessionRefresher(
        gh<_i361.Dio>(instanceName: 'bareDio'),
        gh<_i453.SessionStorage>(),
        gh<_i988.SessionExpiry>(),
      ),
    );
    gh.lazySingleton<_i242.CatalogRemoteDataSource>(
      () =>
          _i242.CatalogRemoteDataSource(gh<_i361.Dio>(instanceName: 'bareDio')),
    );
    gh.factoryParam<_i67.ItemSelectionCubit, _i1039.Item, dynamic>(
      (item, _) => _i67.ItemSelectionCubit(item),
    );
    gh.lazySingleton<_i902.CatalogRepository>(
      () => _i379.CatalogRepositoryImpl(gh<_i242.CatalogRemoteDataSource>()),
    );
    gh.lazySingleton<_i226.RefreshInterceptor>(
      () => _i226.RefreshInterceptor(
        gh<_i571.SessionRefresher>(),
        gh<_i361.Dio>(instanceName: 'bareDio'),
      ),
    );
    gh.factory<_i287.GetOrderableItems>(
      () => _i287.GetOrderableItems(gh<_i902.CatalogRepository>()),
    );
    gh.factory<_i455.CatalogCubit>(
      () => _i455.CatalogCubit(gh<_i287.GetOrderableItems>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i509.AuthInterceptor>(),
        gh<_i226.RefreshInterceptor>(),
      ),
    );
    gh.lazySingleton<_i458.AuthRemoteDataSource>(
      () => _i458.AuthRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i517.AuthRepository>(
      () => _i202.AuthRepositoryImpl(
        gh<_i458.AuthRemoteDataSource>(),
        gh<_i453.SessionStorage>(),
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
