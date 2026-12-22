import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/catalog/domain/usecases/get_all_items.dart';
import 'package:first_clean/features/catalog/domain/usecases/get_orderable_items.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

Map<String, Object> _service(int id, String name, {required bool dynamic}) => {
  'itemServiceID': id,
  'serviceName': name,
  'price': 40,
  'durationDays': 2,
  'isDynamicPrice': dynamic,
};

final _body = {
  'isSuccess': true,
  'data': [
    {
      'itemID': 1,
      'itemName': 'قميص',
      'services': [
        _service(1, 'غسيل فقط', dynamic: false),
        _service(2, 'تنظيف جاف', dynamic: true),
      ],
    },
    {
      'itemID': 2,
      'itemName': 'سجادة',
      'services': [_service(3, 'غسيل سجاد', dynamic: true)],
    },
    {'itemID': 3, 'itemName': 'شال', 'services': <Object>[]},
  ],
};

void main() {
  tearDown(getIt.reset);

  test('customers get dynamic-price services and items too', () async {
    configureDependencies();
    useCatalog(body: _body);
    final items = (await getIt<GetOrderableItems>()()).getOrElse((_) => []);
    expect(items.map((item) => item.itemID), [1, 2, 3]);
    expect(items.first.services.map((s) => s.itemServiceID), [1, 2]);
    expect(items[1].services.single.isDynamicPrice, isTrue);
  });

  test('the full list keeps dynamic-price services for admins', () async {
    configureDependencies();
    useCatalog(body: _body);
    final items = (await getIt<GetAllItems>()()).getOrElse((_) => []);
    expect(items, hasLength(3));
    expect(items.first.services.last.isDynamicPrice, isTrue);
    expect(items[1].services.single.itemServiceID, 3);
  });

  testWidgets('the item page shows the dynamic service without a price', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
    configureDependencies();
    useCatalog(body: _body);
    await open(tester);
    getIt<GoRouter>().go(Routes.item(1));
    await tester.pumpAndSettle();
    expect(find.text('غسيل فقط'), findsOneWidget);
    expect(find.text('تنظيف جاف'), findsOneWidget);
    expect(find.text(CatalogStrings.dynamicPrice), findsOneWidget);
    expect(find.text('40 ج'), findsNWidgets(2));
    await tester.tap(find.text('تنظيف جاف'));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.pricedLater), findsOneWidget);
    getIt<GoRouter>().go(Routes.item(2));
    await tester.pumpAndSettle();
    expect(find.text('غسيل سجاد'), findsOneWidget);
  });

  testWidgets('the home card of a dynamic-only item has no number', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
    configureDependencies();
    useCatalog(body: _body);
    await open(tester);
    expect(find.text(CatalogStrings.dynamicPriceShort), findsOneWidget);
    expect(find.text(CatalogStrings.from('40 ج')), findsOneWidget);
  });

  testWidgets('admin items still show dynamic-price services', (tester) async {
    configureAdmin();
    useCatalog(body: _body);
    await open(tester);
    await visit(tester, Routes.adminItems);
    expect(find.text('تنظيف جاف'), findsOneWidget);
  });

  testWidgets('editing a dynamic-price service keeps it dynamic', (
    tester,
  ) async {
    final backend = configureAdmin();
    useCatalog(body: _body);
    await open(tester);
    await visit(tester, Routes.adminItems);
    await tester.tap(find.byTooltip(AdminItemStrings.editService).last);
    await tester.pumpAndSettle();
    await fill(tester, ['55', '3']);
    await tester.tap(find.text(AdminItemStrings.save));
    await tester.pumpAndSettle();
    expect(backend.sentTo(Endpoints.adminUpdateService), {
      'itemServiceID': 2,
      'price': 55.0,
      'durationDays': 3,
      'isDynamicPrice': true,
    });
  });
}
