import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:first_clean/features/catalog/presentation/cubits/home_state.dart';
import 'package:first_clean/features/catalog/presentation/widgets/cart_count_badge.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_card.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

void main() {
  setUp(() {
    configureDependencies();
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
  });
  tearDown(getIt.reset);

  Finder badge(String count) => find.descendant(
    of: find.byType(CartCountBadge),
    matching: find.text(count),
  );

  testWidgets('chooses a service and adds it to the cart', (tester) async {
    useCatalog();
    await open(tester);
    expect(find.byType(ItemCard), findsNWidgets(HomeState.previewCount));
    await tester.tap(find.text('قميص'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('غسيل فقط'));
    await tester.tap(find.byTooltip(AppStrings.increase));
    await tester.pump();
    expect(
      find.descendant(of: find.byType(ItemPanel), matching: find.text('40 ج')),
      findsOneWidget,
    );
    await submit(tester);
    expect(badge('2'), findsOneWidget);
    expect(
      tester.widget<ItemCard>(find.byType(ItemCard).first).isHighlighted,
      isTrue,
    );

    await getIt<SessionCubit>().logout();
    await tester.pumpAndSettle();
    expect(find.byType(CartCountBadge), findsNothing);
  });

  testWidgets('searches and shows all items', (tester) async {
    useCatalog();
    await open(tester);
    await tester.enterText(find.byType(TextField), 'بدله');
    await tester.pump();
    expect(find.byType(ItemCard), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'حذاء');
    await tester.pump();
    expect(find.text(CatalogStrings.noMatchTitle), findsOneWidget);
    await tester.enterText(find.byType(TextField), '');
    await tester.tap(find.text(CatalogStrings.showAll));
    await tester.pump();
    expect(find.text('جاكيت'), findsOneWidget);
    expect(find.text(CatalogStrings.unavailable), findsOneWidget);
  });

  testWidgets('shows an error and retries', (tester) async {
    useCatalog(status: 500, body: {'message': 'boom'});
    await open(tester);
    expect(find.text(AppStrings.serverError), findsOneWidget);
    useCatalog();
    await tester.ensureVisible(find.text(AppStrings.retry));
    await tester.tap(find.text(AppStrings.retry));
    await tester.pumpAndSettle();
    expect(find.byType(ItemCard), findsNWidgets(HomeState.previewCount));
  });

  testWidgets('explains missing items and services', (tester) async {
    useCatalog();
    await open(tester);
    for (final (path, message) in [
      (Routes.item(99), CatalogStrings.missingItemTitle),
      ('${Routes.home}/item/abc', CatalogStrings.missingItemTitle),
      (Routes.item(9), CatalogStrings.noServicesTitle),
    ]) {
      getIt<GoRouter>().go(path);
      await tester.pumpAndSettle();
      expect(find.text(message), findsOneWidget, reason: path);
    }
  });

  testWidgets('fits a small screen with large text', (tester) async {
    useCatalog();
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    tester.view.physicalSize = const Size(320, 568);
    await tester.pumpAndSettle();
    getIt<GoRouter>().go(Routes.item(1));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
