import 'package:first_clean/core/theme/app_theme.dart';
import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/features/orders/data/models/order_details_model.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_state.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:first_clean/features/orders/presentation/widgets/delivery_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/checkout_fixtures.dart';

void main() {
  testWidgets('shows the local day of an order after midnight', (tester) async {
    final details = OrderDetailsModel.fromJson({
      ...receiptJson,
      'items': [
        {'orderItemID': 4, 'expectedDeliveryDate': '2026-12-02T23:27:55.147'},
        {'orderItemID': 5, 'expectedDeliveryDate': '2026-12-01T23:27:55.147'},
      ],
    }).toEntity();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: DeliveryNote(state: OrderDetailsState.loaded(details)),
        ),
      ),
    );
    final local = DateTime.utc(2026, 12, 1, 22, 27, 55, 147).toLocal();
    final day = DateFormatter.weekdayDayMonth(local);
    expect(find.text(OrderStrings.nearestDelivery(day)), findsOneWidget);
  });
}
