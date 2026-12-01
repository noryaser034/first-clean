import 'package:dio/dio.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'admin_backend.dart';
import 'catalog_fixtures.dart';
import 'fake_token.dart';
import 'stored_values.dart';

AdminBackend configureAdmin() {
  configureDependencies();
  useCatalog();
  final backend = AdminBackend();
  getIt<Dio>().httpClientAdapter = backend.adapter;
  FlutterSecureStorage.setMockInitialValues(
    storedValues(fakeToken('Admin', name: 'منى')),
  );
  return backend;
}

Future<void> visit(WidgetTester tester, String route) async {
  getIt<GoRouter>().go(route);
  await tester.pumpAndSettle();
}
