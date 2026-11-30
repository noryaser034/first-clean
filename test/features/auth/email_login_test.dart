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

  testWidgets('pasting an email switches the mode', (tester) async {
    await open(tester);
    await tester.enterText(find.byType(TextFormField).first, 'admin@mail.com');
    await tester.pump();
    expect(find.byType(CountryCodeBox), findsNothing);
    expect(find.text('admin@mail.com'), findsOneWidget);
    await tester.tap(find.text(AuthStrings.usePhone));
    await tester.pumpAndSettle();
    expect(find.byType(CountryCodeBox), findsOneWidget);
    expect(find.text('admin@mail.com'), findsNothing);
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
