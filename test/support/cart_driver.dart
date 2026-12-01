import 'package:dio/dio.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/catalog/presentation/pages/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'auth_driver.dart';
import 'catalog_fixtures.dart';
import 'checkout_fixtures.dart';
import 'fake_token.dart';
import 'stored_values.dart';

CheckoutBackend configureCheckout() {
  configureDependencies();
  useCatalog();
  final backend = CheckoutBackend();
  getIt<Dio>().httpClientAdapter = backend.adapter;
  FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
  return backend;
}

Future<void> openCart(WidgetTester tester) async {
  await open(tester);
  tester.element(find.byType(HomePage)).read<CartCubit>()
    ..add(cartLine(1, 25, 2))
    ..add(cartLine(2, 15, 1));
  getIt<GoRouter>().go(Routes.cart);
  await tester.pumpAndSettle();
}
