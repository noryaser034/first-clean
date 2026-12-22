import 'dart:ui';

import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/status_picker_option.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/online_statuses_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_statuses_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_status_picker.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';
import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';

void main() {
  late AdminBackend backend;

  setUp(() => backend = configureAdmin());
  tearDown(getIt.reset);

  test('loads the offline statuses once and keeps them', () async {
    final cubit = getIt<OfflineStatusesCubit>();
    await cubit.load();
    await cubit.load();
    expect(cubit.state.available.map((status) => status.statusID), [5, 6, 7]);
    expect(backend.count(Endpoints.adminOfflineStatuses), 1);
    await cubit.close();
  });

  test('loads the online statuses once and keeps them', () async {
    final cubit = getIt<OnlineStatusesCubit>();
    await cubit.load();
    await cubit.load();
    expect(cubit.state.available.map((status) => status.statusID), [
      1,
      2,
      3,
      4,
    ]);
    expect(backend.count(Endpoints.adminOrderStatuses), 1);
    expect(backend.count(Endpoints.adminOfflineStatuses), 0);
    await cubit.close();
  });

  test('a failed online load retries and reset forgets it', () async {
    backend.failing.add(Endpoints.adminOrderStatuses);
    final cubit = getIt<OnlineStatusesCubit>();
    await cubit.load();
    expect(cubit.state, isA<OrderStatusesFailed>());
    backend.failing.clear();
    await cubit.load();
    expect(cubit.state, isA<OrderStatusesLoaded>());
    cubit.reset();
    expect(cubit.state, isA<OrderStatusesIdle>());
    await cubit.close();
  });

  test('retries after a failure and forgets on reset', () async {
    backend.failing.add(Endpoints.adminOfflineStatuses);
    final cubit = getIt<OfflineStatusesCubit>();
    await cubit.load();
    expect(cubit.state, isA<OrderStatusesFailed>());
    expect(cubit.state.available, isEmpty);
    backend.failing.clear();
    await cubit.load();
    expect(cubit.state, isA<OrderStatusesLoaded>());
    cubit.reset();
    expect(cubit.state, isA<OrderStatusesIdle>());
    await cubit.close();
  });

  testWidgets('an offline order picks from the offline statuses', (
    tester,
  ) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(105));
    await tester.tap(find.byType(OrderStatusPicker));
    await tester.pumpAndSettle();
    expect(find.byType(StatusPickerOption), findsNWidgets(3));
    expect(find.text('جاري الاستلام'), findsNothing);
    await tester.tap(find.widgetWithText(StatusPickerOption, 'تم الانتهاء'));
    await tester.pumpAndSettle();
    expect(backend.sentTo(Endpoints.adminUpdateOrderStatus), {
      'orderID': 105,
      'statusID': 6,
    });
    await visit(tester, Routes.adminOrder(105));
    expect(backend.count(Endpoints.adminOfflineStatuses), 1);
  });

  testWidgets('the status sheet fits a small screen with large text', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.resetPhysicalSize);
    await visit(tester, Routes.adminOrder(104));
    await tester.tap(find.byType(OrderStatusPicker));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(StatusPickerOption), findsWidgets);
  });

  testWidgets('an online order picks from the online statuses', (tester) async {
    await open(tester);
    await visit(tester, Routes.adminOrder(104));
    await tester.tap(find.byType(OrderStatusPicker));
    await tester.pumpAndSettle();
    expect(find.byType(StatusPickerOption), findsNWidgets(4));
    expect(backend.count(Endpoints.adminOfflineStatuses), 0);
    expect(backend.count(Endpoints.adminOrderStatuses), 1);
    final current = tester.widget<StatusPickerOption>(
      find.widgetWithText(StatusPickerOption, 'تم الاستلام بواسطة المغسلة'),
    );
    expect(current.isCurrent, isTrue);
  });
}
