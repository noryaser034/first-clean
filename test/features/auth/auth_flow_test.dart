import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:first_clean/core/widgets/customer_bottom_nav.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/fake_adapter.dart';

void main() {
  late FakeAdapter adapter;

  setUp(() => adapter = configureFakeBackend());
  tearDown(getIt.reset);

  testWidgets('login, then logout returns to login', (tester) async {
    await open(tester);
    await fill(tester, ['01012345678', 'secret12']);
    await submit(tester);
    expect(find.byType(CustomerBottomNav), findsOneWidget);
    getIt<GoRouter>().go(Routes.profile);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('تسجيل الخروج'));
    await tester.tap(find.text('تسجيل الخروج'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(await getIt<SessionStorage>().read(), isNull);
  });

  testWidgets('wrong password shows the Arabic message', (tester) async {
    adapter.replies[AuthApi.loginPath] = (
      status: 400,
      body: 'Invalid credentials',
    );
    await open(tester);
    await fill(tester, ['01012345678', 'x']);
    await submit(tester);
    expect(find.text(AuthStrings.invalidCredentials), findsOneWidget);
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('a rate limited login asks to wait a minute', (tester) async {
    adapter.replies[AuthApi.loginPath] = (status: 429, body: '');
    await open(tester);
    await fill(tester, ['01012345678', 'secret12']);
    await submit(tester);
    expect(find.text(AppStrings.tooManyRequestsError), findsOneWidget);
    expect(find.text(AuthStrings.invalidCredentials), findsNothing);
    expect(find.byType(LoginPage), findsOneWidget);
  });
}
