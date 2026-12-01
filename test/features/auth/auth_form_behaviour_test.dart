import 'package:first_clean/core/config/validation_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

void main() {
  tearDown(getIt.reset);

  testWidgets('next skips the password eye', (tester) async {
    configureFakeBackend();
    await openRegister(tester);
    final fields = find.byType(EditableText);
    await tester.tap(fields.first);
    await tester.pump();
    for (var index = 0; index < 5; index++) {
      final field = tester.widget<EditableText>(fields.at(index));
      expect(field.focusNode.hasFocus, isTrue, reason: 'field $index');
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pump();
    }
  });

  testWidgets('a corrected field drops its message', (tester) async {
    configureFakeBackend();
    await openRegister(tester);
    await submit(tester);
    expect(find.text(ValidationStrings.requiredFirstName), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).first, 'محمد');
    await tester.pumpAndSettle();
    expect(find.text(ValidationStrings.requiredFirstName), findsNothing);
    expect(find.text(ValidationStrings.requiredLastName), findsOneWidget);
  });

  testWidgets('home has dark status icons after a restored session', (
    tester,
  ) async {
    configureDependencies();
    useCatalog();
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
    await open(tester);
    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.dark);
  });
}
