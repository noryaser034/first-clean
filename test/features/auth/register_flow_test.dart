import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/config/validation_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/app_checkbox_row.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/pages/login_page.dart';
import 'package:first_clean/features/auth/presentation/pages/register_page.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_driver.dart';
import '../../support/fake_adapter.dart';

void main() {
  late FakeAdapter adapter;

  setUp(() => adapter = configureFakeBackend());
  tearDown(getIt.reset);

  const registerValues = ['محمد', 'علي', '01012345678', 'secret12', 'secret12'];

  testWidgets('empty register form shows every message', (tester) async {
    await openRegister(tester);
    await submit(tester);
    for (final message in [
      ValidationStrings.requiredFirstName,
      ValidationStrings.requiredLastName,
      ValidationStrings.requiredPhone,
      ValidationStrings.requiredConfirmation,
      ValidationStrings.requiredTerms,
    ]) {
      expect(find.text(message), findsOneWidget, reason: message);
    }
    expect(adapter.sent, isEmpty);
  });

  testWidgets('register signs the new customer in', (tester) async {
    await openRegister(tester);
    await fill(tester, registerValues);
    await tester.tap(find.byType(AppCheckboxRow));
    await submit(tester);
    expect(find.byType(CustomerBottomNav), findsOneWidget);
    expect(find.byType(RegisterPage), findsNothing);
  });

  testWidgets('a taken phone never mentions the email', (tester) async {
    adapter.replies[AuthApi.registerPath] = (
      status: 400,
      body: {'message': 'Email already exists'},
    );
    await openRegister(tester);
    await fill(tester, registerValues);
    await tester.tap(find.byType(AppCheckboxRow));
    await submit(tester);
    expect(find.text(AuthStrings.phoneTaken), findsOneWidget);
    expect(find.textContaining('mail'), findsNothing);
  });

  testWidgets('register falls back to login', (tester) async {
    adapter.replies[AuthApi.loginPath] = (status: 400, body: 'Not active');
    await openRegister(tester);
    await fill(tester, registerValues);
    await tester.tap(find.byType(AppCheckboxRow));
    await submit(tester);
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text(AuthStrings.accountCreated), findsOneWidget);
  });

  testWidgets('a rate limited login after register asks to wait', (
    tester,
  ) async {
    adapter.replies[AuthApi.loginPath] = (status: 429, body: '');
    await openRegister(tester);
    await fill(tester, registerValues);
    await tester.tap(find.byType(AppCheckboxRow));
    await submit(tester);
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text(AuthStrings.accountCreatedWait), findsOneWidget);
    expect(find.text(AuthStrings.accountCreated), findsNothing);
  });
}
