import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

void main() {
  tearDown(getIt.reset);

  testWidgets('next moves through every field in order', (tester) async {
    configureDependencies();
    useCatalog();
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
    await open(tester);
    getIt<GoRouter>().go(Routes.profileNewAddress);
    await tester.pumpAndSettle();
    final fields = find.byType(EditableText);
    await tester.tap(fields.first);
    await tester.pump();
    for (var index = 0; index < 6; index++) {
      final field = tester.widget<EditableText>(fields.at(index));
      expect(field.focusNode.hasFocus, isTrue, reason: 'field $index');
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pump();
    }
  });
}
