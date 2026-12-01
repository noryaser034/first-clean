import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_driver.dart';

void main() {
  tearDown(getIt.reset);

  testWidgets('an expired session pre-fills the phone and warns', (
    tester,
  ) async {
    configureFakeBackend();
    getIt<SessionExpiry>().notifyExpired(phone: '01012345678');
    await open(tester);
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text('01012345678'), findsOneWidget);
    expect(find.text(AuthStrings.sessionExpired), findsOneWidget);
  });

  testWidgets('a normal login start shows no warning', (tester) async {
    configureFakeBackend();
    await open(tester);
    expect(find.text(AuthStrings.sessionExpired), findsNothing);
  });

  testWidgets('the expiry phone is taken only once', (tester) async {
    final expiry = SessionExpiry()..notifyExpired(phone: '01000000001');
    expect(expiry.takeExpiredPhone(), '01000000001');
    expect(expiry.takeExpiredPhone(), isNull);
  });
}
