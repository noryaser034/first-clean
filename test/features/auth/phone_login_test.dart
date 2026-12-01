import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/config/validation_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/admin_bottom_nav.dart';
import 'package:first_clean/features/auth/presentation/widgets/country_code_box.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_driver.dart';
import '../../support/fake_adapter.dart';
import '../../support/fake_token.dart';

void main() {
  late FakeAdapter adapter;

  setUp(() => adapter = configureFakeBackend());
  tearDown(getIt.reset);

  testWidgets('login offers the phone only', (tester) async {
    await open(tester);
    final field = tester.widget<EditableText>(find.byType(EditableText).first);
    expect(field.keyboardType, TextInputType.phone);
    expect(find.byType(CountryCodeBox), findsOneWidget);
    expect(find.textContaining('البريد'), findsNothing);
    expect(find.text('نفس الشاشة للعميل والأدمن'), findsNothing);
  });

  testWidgets('rejects emails and letters as an invalid phone', (tester) async {
    await open(tester);
    for (final login in ['admin@mail.com', 'admin', '123@', 'نور']) {
      await fill(tester, [login, 'secret12']);
      await submit(tester);
      expect(find.text(ValidationStrings.invalidPhone), findsOneWidget);
      expect(find.byType(CountryCodeBox), findsOneWidget);
    }
    expect(adapter.sent, isNot(contains(AuthApi.loginPath)));
  });

  testWidgets('an admin signs in with a phone', (tester) async {
    adapter.replies[AuthApi.loginPath] = (
      status: 200,
      body: loginBody(fakeToken('Admin')),
    );
    await open(tester);
    await fill(tester, ['+20 101 234 5678', 'secret12']);
    await submit(tester);
    expect(find.byType(AdminBottomNav), findsOneWidget);
    expect(adapter.sent[AuthApi.loginPath], {
      'email': '01012345678@firstclean.invalid',
      'passwordHash': 'secret12',
    });
  });

  testWidgets('fits a small screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    tester.view.physicalSize = const Size(320, 568);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(PrimaryButton));
    await tester.pumpAndSettle();
    await submit(tester);
    expect(find.text(ValidationStrings.requiredPhone), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
