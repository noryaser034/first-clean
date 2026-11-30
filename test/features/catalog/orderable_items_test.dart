import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/catalog/domain/usecases/get_orderable_items.dart';
import 'package:first_clean/features/catalog/presentation/widgets/service_list.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

void main() {
  setUp(configureDependencies);
  tearDown(getIt.reset);

  test('drops services the server cannot order', () async {
    useCatalog();
    final result = await getIt<GetOrderableItems>()();
    final items = result.getOrElse((_) => []);
    expect(items.first.services.map((service) => service.itemServiceID), [
      1,
      2,
    ]);
    expect(items, hasLength(8));
  });

  testWidgets('the item page hides service zero', (tester) async {
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
    useCatalog();
    await open(tester);
    getIt<GoRouter>().go(Routes.item(1));
    await tester.pumpAndSettle();
    expect(find.byType(ServiceList), findsOneWidget);
    expect(find.text('غسيل وكوي'), findsNothing);
    expect(find.text('كوي فقط'), findsOneWidget);
  });
}
