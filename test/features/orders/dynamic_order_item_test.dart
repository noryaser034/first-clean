import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_item_text.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

OrderItem _item({required double unitPrice, required double subTotal}) =>
    OrderItem(
      orderItemID: 1,
      itemName: 'سجاد',
      serviceName: 'تنظيف',
      quantity: 2,
      unitPrice: unitPrice,
      subTotal: subTotal,
      statusName: 'جاري الاستلام',
    );

Future<void> _show(WidgetTester tester, OrderItem item) => tester.pumpWidget(
  Directionality(
    textDirection: TextDirection.rtl,
    child: OrderItemText(item: item),
  ),
);

void main() {
  test('tells a pending dynamic line from a priced one', () {
    expect(_item(unitPrice: 0, subTotal: 0).isAwaitingPrice, isTrue);
    expect(_item(unitPrice: 0, subTotal: 120).isAwaitingPrice, isFalse);
    expect(_item(unitPrice: 0, subTotal: 120).hasLumpPrice, isTrue);
    expect(_item(unitPrice: 25, subTotal: 50).hasLumpPrice, isFalse);
  });

  testWidgets('a line without a price waits for pricing', (tester) async {
    await _show(tester, _item(unitPrice: 0, subTotal: 0));
    expect(find.text(OrderStrings.awaitingPrice), findsOneWidget);
  });

  testWidgets('shows the new price once the admin sets it', (tester) async {
    await _show(tester, _item(unitPrice: 0, subTotal: 120));
    expect(find.text(OrderStrings.awaitingPrice), findsNothing);
    expect(find.text(OrderStrings.lumpPrice(2, '120 ج')), findsOneWidget);
  });

  testWidgets('a fixed line keeps the unit price math', (tester) async {
    await _show(tester, _item(unitPrice: 25, subTotal: 50));
    expect(
      find.text(OrderStrings.itemPrice(2, '25 ج', '50 ج')),
      findsOneWidget,
    );
  });
}
