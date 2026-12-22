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
import 'package:first_clean/core/session/legacy_credentials.dart' as _i435;
import 'package:first_clean/core/session/session_expiry.dart' as _i988;
import 'package:first_clean/core/session/session_storage.dart' as _i453;
import 'package:first_clean/features/addresses/data/datasources/addresses_remote_data_source.dart'
    as _i776;
import 'package:first_clean/features/addresses/data/repositories/addresses_repository_impl.dart'
    as _i225;
import 'package:first_clean/features/addresses/domain/repositories/addresses_repository.dart'
    as _i96;
import 'package:first_clean/features/addresses/domain/usecases/create_address.dart'
    as _i867;
import 'package:first_clean/features/addresses/domain/usecases/get_my_addresses.dart'
    as _i301;
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart'
    as _i334;
import 'package:first_clean/features/addresses/presentation/cubits/new_address_cubit.dart'
    as _i386;
import 'package:first_clean/features/admin_coupons/data/datasources/coupons_remote_data_source.dart'
    as _i158;
import 'package:first_clean/features/admin_coupons/data/repositories/coupons_repository_impl.dart'
    as _i639;
import 'package:first_clean/features/admin_coupons/domain/repositories/coupons_repository.dart'
    as _i441;
import 'package:first_clean/features/admin_coupons/domain/usecases/create_coupon.dart'
    as _i1011;
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_cubit.dart'
    as _i121;
import 'package:first_clean/features/admin_items/data/datasources/admin_items_remote_data_source.dart'
    as _i21;
import 'package:first_clean/features/admin_items/data/repositories/admin_items_repository_impl.dart'
    as _i424;
import 'package:first_clean/features/admin_items/domain/repositories/admin_items_repository.dart'
    as _i87;
import 'package:first_clean/features/admin_items/domain/usecases/create_item.dart'
    as _i24;
import 'package:first_clean/features/admin_items/domain/usecases/create_service.dart'
    as _i422;
import 'package:first_clean/features/admin_items/domain/usecases/delete_item.dart'
    as _i14;
import 'package:first_clean/features/admin_items/domain/usecases/update_service.dart'
    as _i528;
import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_cubit.dart'
    as _i686;
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart'
    as _i219;
import 'package:first_clean/features/admin_orders/data/datasources/admin_orders_remote_data_source.dart'
    as _i996;
import 'package:first_clean/features/admin_orders/data/repositories/admin_orders_repository_impl.dart'
    as _i537;
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart'
    as _i882;
import 'package:first_clean/features/admin_orders/domain/usecases/assign_tag.dart'
    as _i71;
import 'package:first_clean/features/admin_orders/domain/usecases/create_offline_order.dart'
    as _i539;
import 'package:first_clean/features/admin_orders/domain/usecases/create_tag.dart'
    as _i811;
import 'package:first_clean/features/admin_orders/domain/usecases/get_admin_order.dart'
    as _i936;
import 'package:first_clean/features/admin_orders/domain/usecases/get_admin_orders.dart'
    as _i894;
import 'package:first_clean/features/admin_orders/domain/usecases/get_available_tags.dart'
    as _i886;
import 'package:first_clean/features/admin_orders/domain/usecases/get_offline_order_items.dart'
    as _i862;
import 'package:first_clean/features/admin_orders/domain/usecases/get_offline_statuses.dart'
    as _i1024;
import 'package:first_clean/features/admin_orders/domain/usecases/get_online_statuses.dart'
    as _i1022;
import 'package:first_clean/features/admin_orders/domain/usecases/update_item_price.dart'
    as _i1015;
import 'package:first_clean/features/admin_orders/domain/usecases/update_item_status.dart'
    as _i229;
import 'package:first_clean/features/admin_orders/domain/usecases/update_order_status.dart'
    as _i858;
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart'
    as _i203;
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart'
    as _i68;
import 'package:first_clean/features/admin_orders/presentation/cubits/item_price_cubit.dart'
    as _i148;
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_cubit.dart'
    as _i171;
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_items_cubit.dart'
    as _i602;
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart'
    as _i93;
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_statuses_cubit.dart'
    as _i214;
import 'package:first_clean/features/admin_orders/presentation/cubits/online_statuses_cubit.dart'
    as _i418;
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart'
    as _i598;
import 'package:first_clean/features/admin_users/data/datasources/persons_remote_data_source.dart'
    as _i662;
import 'package:first_clean/features/admin_users/data/repositories/persons_repository_impl.dart'
    as _i212;
import 'package:first_clean/features/admin_users/domain/repositories/persons_repository.dart'
    as _i709;
import 'package:first_clean/features/admin_users/domain/usecases/get_person.dart'
    as _i738;
import 'package:first_clean/features/admin_users/domain/usecases/get_persons.dart'
    as _i629;
import 'package:first_clean/features/admin_users/presentation/cubits/person_cubit.dart'
    as _i820;
import 'package:first_clean/features/admin_users/presentation/cubits/persons_cubit.dart'
    as _i243;
import 'package:first_clean/features/admin_users/presentation/cubits/persons_filter_cubit.dart'
    as _i31;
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
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart'
    as _i88;
import 'package:first_clean/features/catalog/data/datasources/catalog_remote_data_source.dart'
    as _i242;
import 'package:first_clean/features/catalog/data/repositories/catalog_repository_impl.dart'
    as _i379;
import 'package:first_clean/features/catalog/domain/entities/item.dart'
    as _i1039;
import 'package:first_clean/features/catalog/domain/repositories/catalog_repository.dart'
    as _i902;
import 'package:first_clean/features/catalog/domain/usecases/get_all_items.dart'
    as _i1072;
import 'package:first_clean/features/catalog/domain/usecases/get_orderable_items.dart'
    as _i287;
import 'package:first_clean/features/catalog/presentation/cubits/catalog_cubit.dart'
    as _i455;
import 'package:first_clean/features/catalog/presentation/cubits/home_cubit.dart'
    as _i228;
import 'package:first_clean/features/catalog/presentation/cubits/item_selection_cubit.dart'
    as _i67;
import 'package:first_clean/features/orders/data/datasources/orders_remote_data_source.dart'
    as _i393;
import 'package:first_clean/features/orders/data/repositories/orders_repository_impl.dart'
    as _i914;
import 'package:first_clean/features/orders/domain/repositories/orders_repository.dart'
    as _i1030;
import 'package:first_clean/features/orders/domain/usecases/get_my_orders.dart'
    as _i990;
import 'package:first_clean/features/orders/domain/usecases/get_order_details.dart'
    as _i116;
import 'package:first_clean/features/orders/domain/usecases/place_order.dart'
    as _i338;
import 'package:first_clean/features/orders/presentation/cubits/order_details_cubit.dart'
    as _i510;
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart'
    as _i194;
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
    gh.factory<_i598.OrdersFilterCubit>(() => _i598.OrdersFilterCubit());
    gh.factory<_i31.PersonsFilterCubit>(() => _i31.PersonsFilterCubit());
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
    gh.lazySingleton<_i435.LegacyCredentials>(
      () => _i435.LegacyCredentials(gh<_i558.FlutterSecureStorage>()),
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
    gh.factory<_i862.GetOfflineOrderItems>(
      () => _i862.GetOfflineOrderItems(gh<_i902.CatalogRepository>()),
    );
    gh.factory<_i1072.GetAllItems>(
      () => _i1072.GetAllItems(gh<_i902.CatalogRepository>()),
    );
    gh.factory<_i287.GetOrderableItems>(
      () => _i287.GetOrderableItems(gh<_i902.CatalogRepository>()),
    );
    gh.factory<_i455.CatalogCubit>(
      () => _i455.CatalogCubit(gh<_i287.GetOrderableItems>()),
    );
    gh.factory<_i686.AdminItemsCubit>(
      () => _i686.AdminItemsCubit(gh<_i1072.GetAllItems>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i509.AuthInterceptor>(),
        gh<_i226.RefreshInterceptor>(),
      ),
    );
    gh.factory<_i602.OfflineItemsCubit>(
      () => _i602.OfflineItemsCubit(gh<_i862.GetOfflineOrderItems>()),
    );
    gh.lazySingleton<_i776.AddressesRemoteDataSource>(
      () => _i776.AddressesRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i158.CouponsRemoteDataSource>(
      () => _i158.CouponsRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i21.AdminItemsRemoteDataSource>(
      () => _i21.AdminItemsRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i996.AdminOrdersRemoteDataSource>(
      () => _i996.AdminOrdersRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i662.PersonsRemoteDataSource>(
      () => _i662.PersonsRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i458.AuthRemoteDataSource>(
      () => _i458.AuthRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i393.OrdersRemoteDataSource>(
      () => _i393.OrdersRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i517.AuthRepository>(
      () => _i202.AuthRepositoryImpl(
        gh<_i458.AuthRemoteDataSource>(),
        gh<_i453.SessionStorage>(),
        gh<_i435.LegacyCredentials>(),
      ),
    );
    gh.lazySingleton<_i441.CouponsRepository>(
      () => _i639.CouponsRepositoryImpl(gh<_i158.CouponsRemoteDataSource>()),
    );
    gh.lazySingleton<_i96.AddressesRepository>(
      () =>
          _i225.AddressesRepositoryImpl(gh<_i776.AddressesRemoteDataSource>()),
    );
    gh.factory<_i1011.CreateCoupon>(
      () => _i1011.CreateCoupon(gh<_i441.CouponsRepository>()),
    );
    gh.lazySingleton<_i709.PersonsRepository>(
      () => _i212.PersonsRepositoryImpl(gh<_i662.PersonsRemoteDataSource>()),
    );
    gh.factory<_i500.Login>(() => _i500.Login(gh<_i517.AuthRepository>()));
    gh.factory<_i540.Logout>(() => _i540.Logout(gh<_i517.AuthRepository>()));
    gh.factory<_i913.Register>(
      () => _i913.Register(gh<_i517.AuthRepository>()),
    );
    gh.factory<_i545.RestoreSession>(
      () => _i545.RestoreSession(gh<_i517.AuthRepository>()),
    );
    gh.lazySingleton<_i882.AdminOrdersRepository>(
      () => _i537.AdminOrdersRepositoryImpl(
        gh<_i996.AdminOrdersRemoteDataSource>(),
      ),
    );
    gh.factory<_i71.AssignTag>(
      () => _i71.AssignTag(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i539.CreateOfflineOrder>(
      () => _i539.CreateOfflineOrder(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i811.CreateTag>(
      () => _i811.CreateTag(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i894.GetAdminOrders>(
      () => _i894.GetAdminOrders(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i886.GetAvailableTags>(
      () => _i886.GetAvailableTags(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i1024.GetOfflineStatuses>(
      () => _i1024.GetOfflineStatuses(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i1022.GetOnlineStatuses>(
      () => _i1022.GetOnlineStatuses(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i1015.UpdateItemPrice>(
      () => _i1015.UpdateItemPrice(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i229.UpdateItemStatus>(
      () => _i229.UpdateItemStatus(gh<_i882.AdminOrdersRepository>()),
    );
    gh.factory<_i858.UpdateOrderStatus>(
      () => _i858.UpdateOrderStatus(gh<_i882.AdminOrdersRepository>()),
    );
    gh.lazySingleton<_i1030.OrdersRepository>(
      () => _i914.OrdersRepositoryImpl(gh<_i393.OrdersRemoteDataSource>()),
    );
    gh.lazySingleton<_i87.AdminItemsRepository>(
      () =>
          _i424.AdminItemsRepositoryImpl(gh<_i21.AdminItemsRemoteDataSource>()),
    );
    gh.factory<_i121.CouponFormCubit>(
      () => _i121.CouponFormCubit(gh<_i1011.CreateCoupon>()),
    );
    gh.factory<_i738.GetPerson>(
      () => _i738.GetPerson(gh<_i709.PersonsRepository>()),
    );
    gh.factory<_i629.GetPersons>(
      () => _i629.GetPersons(gh<_i709.PersonsRepository>()),
    );
    gh.factory<_i990.GetMyOrders>(
      () => _i990.GetMyOrders(gh<_i1030.OrdersRepository>()),
    );
    gh.factory<_i116.GetOrderDetails>(
      () => _i116.GetOrderDetails(gh<_i1030.OrdersRepository>()),
    );
    gh.factory<_i338.PlaceOrder>(
      () => _i338.PlaceOrder(gh<_i1030.OrdersRepository>()),
    );
    gh.factoryParam<_i148.ItemPriceCubit, int, int>(
      (_orderId, _orderItemId) => _i148.ItemPriceCubit(
        gh<_i1015.UpdateItemPrice>(),
        _orderId,
        _orderItemId,
      ),
    );
    gh.factory<_i867.CreateAddress>(
      () => _i867.CreateAddress(gh<_i96.AddressesRepository>()),
    );
    gh.factory<_i301.GetMyAddresses>(
      () => _i301.GetMyAddresses(gh<_i96.AddressesRepository>()),
    );
    gh.factoryParam<_i510.OrderDetailsCubit, int, dynamic>(
      (_orderId, _) =>
          _i510.OrderDetailsCubit(gh<_i116.GetOrderDetails>(), _orderId),
    );
    gh.factory<_i418.OnlineStatusesCubit>(
      () => _i418.OnlineStatusesCubit(gh<_i1022.GetOnlineStatuses>()),
    );
    gh.factory<_i214.OfflineStatusesCubit>(
      () => _i214.OfflineStatusesCubit(gh<_i1024.GetOfflineStatuses>()),
    );
    gh.factory<_i386.NewAddressCubit>(
      () => _i386.NewAddressCubit(gh<_i867.CreateAddress>()),
    );
    gh.factory<_i88.CheckoutCubit>(
      () => _i88.CheckoutCubit(gh<_i338.PlaceOrder>()),
    );
    gh.factory<_i359.AuthCubit>(
      () => _i359.AuthCubit(gh<_i500.Login>(), gh<_i913.Register>()),
    );
    gh.factory<_i936.GetAdminOrder>(
      () => _i936.GetAdminOrder(
        gh<_i882.AdminOrdersRepository>(),
        gh<_i902.CatalogRepository>(),
      ),
    );
    gh.factory<_i93.OfflineOrderCubit>(
      () => _i93.OfflineOrderCubit(gh<_i539.CreateOfflineOrder>()),
    );
    gh.lazySingleton<_i585.SessionCubit>(
      () => _i585.SessionCubit(
        gh<_i545.RestoreSession>(),
        gh<_i540.Logout>(),
        gh<_i988.SessionExpiry>(),
      ),
    );
    gh.factory<_i243.PersonsCubit>(
      () => _i243.PersonsCubit(gh<_i629.GetPersons>()),
    );
    gh.factory<_i334.AddressesCubit>(
      () => _i334.AddressesCubit(gh<_i301.GetMyAddresses>()),
    );
    gh.factoryParam<_i820.PersonCubit, int, dynamic>(
      (_personId, _) => _i820.PersonCubit(gh<_i738.GetPerson>(), _personId),
    );
    gh.factoryParam<_i203.AdminOrderCubit, int, dynamic>(
      (orderId, _) => _i203.AdminOrderCubit(
        gh<_i936.GetAdminOrder>(),
        gh<_i858.UpdateOrderStatus>(),
        gh<_i229.UpdateItemStatus>(),
        orderId,
      ),
    );
    gh.factory<_i24.CreateItem>(
      () => _i24.CreateItem(gh<_i87.AdminItemsRepository>()),
    );
    gh.factory<_i422.CreateService>(
      () => _i422.CreateService(gh<_i87.AdminItemsRepository>()),
    );
    gh.factory<_i14.DeleteItem>(
      () => _i14.DeleteItem(gh<_i87.AdminItemsRepository>()),
    );
    gh.factory<_i528.UpdateService>(
      () => _i528.UpdateService(gh<_i87.AdminItemsRepository>()),
    );
    gh.factory<_i194.OrdersCubit>(
      () => _i194.OrdersCubit(gh<_i990.GetMyOrders>()),
    );
    gh.factory<_i68.AdminOrdersCubit>(
      () => _i68.AdminOrdersCubit(gh<_i894.GetAdminOrders>()),
    );
    gh.factoryParam<_i171.ItemTagCubit, int, dynamic>(
      (_orderItemId, _) => _i171.ItemTagCubit(
        gh<_i886.GetAvailableTags>(),
        gh<_i811.CreateTag>(),
        gh<_i71.AssignTag>(),
        _orderItemId,
      ),
    );
    gh.lazySingleton<_i583.GoRouter>(
      () => registerModule.router(gh<_i585.SessionCubit>()),
    );
    gh.factory<_i219.ItemActionCubit>(
      () => _i219.ItemActionCubit(
        gh<_i24.CreateItem>(),
        gh<_i422.CreateService>(),
        gh<_i528.UpdateService>(),
        gh<_i14.DeleteItem>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i430.RegisterModule {}
