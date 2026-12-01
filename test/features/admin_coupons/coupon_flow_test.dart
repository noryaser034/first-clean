import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/core/utils/server_date.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/coupon_driver.dart';

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  Map<String, Object?>? sent() =>
      backend.sentTo(Endpoints.adminCreateCoupon) as Map<String, Object?>?;

  testWidgets('blocks an incomplete coupon', (tester) async {
    await openCoupon(tester);
    await saveCoupon(tester);
    expect(find.text(CouponStrings.requiredCode), findsOneWidget);
    expect(find.text(CouponStrings.invalidValue), findsOneWidget);
    await fill(tester, ['FIRST20', '150']);
    await saveCoupon(tester);
    expect(find.text(CouponStrings.invalidPercentage), findsOneWidget);
    expect(sent(), isNull);
  });

  testWidgets('creates a fixed coupon and clears the form', (tester) async {
    await openCoupon(tester);
    await tester.tap(find.text(CouponStrings.fixed));
    await tester.pump();
    expect(find.text(CouponStrings.fixedValue), findsOneWidget);
    await fill(tester, ['FIRST20', '150']);
    await saveCoupon(tester);
    expect(sent(), {
      'code': 'FIRST20',
      'discountType': 'Fixed',
      'discountValue': 150,
      'maxUses': null,
      'expiryDate': null,
    });
    expect(find.text(CouponStrings.created), findsOneWidget);
    expect(find.text('FIRST20'), findsNothing);
    expect(find.text(CouponStrings.percentageValue), findsOneWidget);
  });

  testWidgets('picks an expiry at the end of the day and removes it', (
    tester,
  ) async {
    await openCoupon(tester);
    await fill(tester, ['FIRST20', '20', '100']);
    await openCalendar(tester);
    final now = DateTime.now();
    await tester.tap(find.text('${now.day}').last);
    await tester.pumpAndSettle();
    expect(find.text(DateFormatter.dayMonthYear(now)), findsOneWidget);
    await openCalendar(tester);
    await tester.tap(find.text(CouponStrings.noExpiry));
    await tester.pumpAndSettle();
    expect(find.text(DateFormatter.dayMonthYear(now)), findsNothing);
    await openCalendar(tester);
    await tester.tap(find.text('${now.day}').last);
    await tester.pumpAndSettle();
    await saveCoupon(tester);
    final expiry = DateTime(now.year, now.month, now.day, 23, 59, 59);
    expect(sent()?['expiryDate'], ServerDate.format(expiry));
    expect(sent()?['maxUses'], 100);
  });

  testWidgets('keeps the form after a failure', (tester) async {
    backend.rejecting[Endpoints.adminCreateCoupon] = 'Code already exists';
    await openCoupon(tester);
    await fill(tester, ['FIRST20', '20']);
    await saveCoupon(tester);
    expect(find.text('Code already exists'), findsOneWidget);
    expect(find.text('FIRST20'), findsOneWidget);
  });
}
