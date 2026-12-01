import 'package:dio/dio.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/app_checkbox_row.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_line_card.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/cart_driver.dart';
import '../../support/offline.dart';

void main() {
  tearDown(getIt.reset);

  void disconnect() => getIt<Dio>().httpClientAdapter = offlineAdapter();

  testWidgets('login keeps the typed values', (tester) async {
    configureFakeBackend();
    disconnect();
    await open(tester);
    await fill(tester, ['01012345678', 'secret12']);
    await submit(tester);
    expect(find.text(AppStrings.networkError), findsOneWidget);
    expect(find.text('01012345678'), findsOneWidget);
  });

  testWidgets('register keeps the typed values', (tester) async {
    configureFakeBackend();
    disconnect();
    await openRegister(tester);
    await fill(tester, ['محمد', 'علي', '01012345678', 'secret12', 'secret12']);
    await tester.tap(find.byType(AppCheckboxRow));
    await submit(tester);
    expect(find.text(AppStrings.networkError), findsOneWidget);
    expect(find.text('محمد'), findsOneWidget);
  });

  testWidgets('an order keeps the cart', (tester) async {
    configureCheckout();
    await openCart(tester);
    disconnect();
    await submit(tester);
    expect(find.text(AppStrings.networkError), findsOneWidget);
    expect(find.byType(CartLineCard), findsNWidgets(2));
  });

  testWidgets('an address keeps the form', (tester) async {
    configureOffline('User');
    await open(tester);
    await visit(tester, Routes.profileNewAddress);
    await fill(tester, ['الدقي', 'شارع', '12', '4', '01012345678', '']);
    await submit(tester);
    expect(find.text(AppStrings.networkError), findsOneWidget);
    expect(find.text('الدقي'), findsOneWidget);
  });
}
