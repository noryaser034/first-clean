import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:first_clean/core/widgets/admin_bottom_nav.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/widgets/country_code_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_driver.dart';
import '../../support/fake_adapter.dart';
import '../../support/fake_token.dart';

void main() {
  late FakeAdapter adapter;

  setUp(() => adapter = configureFakeBackend());
  tearDown(getIt.reset);

  testWidgets('typing an email hides the country code', (tester) async {
    await open(tester);
    final field = find.byType(TextFormField).first;
    expect(find.byType(CountryCodeBox), findsOneWidget);
    await tester.enterText(field, 'admin@mail.com');
    await tester.pump();
    expect(find.byType(CountryCodeBox), findsNothing);
    expect(find.text(AuthStrings.email), findsOneWidget);
    expect(tester.testTextInput.hasAnyClients, isTrue);
    await tester.enterText(field, '010');
    await tester.pump();
    expect(find.byType(CountryCodeBox), findsOneWidget);
  });

  testWidgets('an admin signs in with an email', (tester) async {
    adapter.replies[AuthApi.loginPath] = (
      status: 200,
      body: loginBody(fakeToken('Admin')),
    );
    await open(tester);
    await fill(tester, ['admin@mail.com', 'secret12']);
    await submit(tester);
    expect(find.byType(AdminBottomNav), findsOneWidget);
    expect(adapter.sent[AuthApi.loginPath], {
      'email': 'admin@mail.com',
      'passwordHash': 'secret12',
    });
    final stored = await getIt<SessionStorage>().read();
    expect(stored?.login, 'admin@mail.com');
  });
}
