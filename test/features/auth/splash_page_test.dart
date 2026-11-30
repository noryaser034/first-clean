import 'package:first_clean/app.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/auth/domain/repositories/auth_repository.dart';
import 'package:first_clean/features/auth/presentation/pages/login_page.dart';
import 'package:first_clean/features/auth/presentation/pages/splash_page.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_dot.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/slow_auth_repository.dart';

void main() {
  late SlowAuthRepository repository;

  setUp(() {
    configureDependencies();
    getIt.unregister<AuthRepository>();
    repository = SlowAuthRepository();
    getIt.registerSingleton<AuthRepository>(repository);
  });
  tearDown(getIt.reset);

  Future<void> advance(WidgetTester tester, int milliseconds) async {
    for (var elapsed = 0; elapsed < milliseconds; elapsed += 50) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets('a fast session check still waits for the intro', (tester) async {
    repository.finish();
    await tester.pumpWidget(const FirstCleanApp());
    await advance(tester, 1800);
    expect(find.byType(LoginPage), findsNothing);
    await advance(tester, 300);
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(SplashPage), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(SplashPage), findsNothing);
  });

  testWidgets('a slow session check keeps the splash looping', (tester) async {
    await tester.pumpWidget(const FirstCleanApp());
    await advance(tester, 4000);
    expect(find.byType(LoginPage), findsNothing);
    expect(tester.hasRunningAnimations, isTrue);
    repository.finish();
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('reduced motion shows the final frame at once', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const FirstCleanApp());
    await tester.pump();
    expect(tester.hasRunningAnimations, isFalse);
    expect(find.byType(SplashDot), findsNWidgets(3));
    repository.finish();
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });
}
