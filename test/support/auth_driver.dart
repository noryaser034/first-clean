import 'package:dio/dio.dart';
import 'package:first_clean/app.dart';
import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/pages/register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'catalog_fixtures.dart';
import 'fake_adapter.dart';
import 'fake_token.dart';

FakeAdapter configureFakeBackend() {
  FlutterSecureStorage.setMockInitialValues({});
  configureDependencies();
  final adapter = FakeAdapter({
    AuthApi.loginPath: (status: 200, body: {'accessToken': fakeToken('User')}),
    AuthApi.registerPath: (status: 200, body: {'isSuccess': true}),
  });
  getIt<Dio>().httpClientAdapter = adapter;
  useCatalog();
  return adapter;
}

Future<void> open(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const FirstCleanApp());
  await tester.pumpAndSettle();
}

Future<void> fill(WidgetTester tester, List<String> values) async {
  for (final (index, value) in values.indexed) {
    await tester.enterText(find.byType(TextFormField).at(index), value);
  }
}

Future<void> submit(WidgetTester tester) async {
  await tester.tap(find.byType(PrimaryButton));
  await tester.pumpAndSettle();
}

Future<void> openRegister(WidgetTester tester) async {
  await open(tester);
  await tester.tap(find.text(AuthStrings.createAccountLink));
  await tester.pumpAndSettle();
  expect(find.byType(RegisterPage), findsOneWidget);
}
