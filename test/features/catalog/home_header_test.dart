import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/catalog/presentation/widgets/promo_banner.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

void main() {
  setUp(configureDependencies);
  tearDown(getIt.reset);

  Future<void> openAs(WidgetTester tester, String? name) async {
    FlutterSecureStorage.setMockInitialValues(
      storedValues(fakeToken('User', name: name)),
    );
    useCatalog();
    await open(tester);
  }

  testWidgets('greets by first name without a promo', (tester) async {
    await openAs(tester, 'محمد');
    expect(find.text('أهلاً محمد'), findsOneWidget);
    expect(find.byType(PromoBanner), findsNothing);
  });

  testWidgets('greets a nameless session', (tester) async {
    await openAs(tester, null);
    expect(find.text('أهلاً بيك'), findsOneWidget);
  });
}
