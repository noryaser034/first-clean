import 'package:first_clean/features/admin_orders/data/models/admin_order_item_model.dart';
import 'package:first_clean/features/orders/data/models/order_item_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const serverItem = {
    'orderItemID': 26,
    'itemName': 'قميص',
    'serviceName': 'مكواه فقط',
    'quantity': 1,
    'unitPrice': 10,
    'subTotal': 10,
    'statusName': 'لم يدخل في مرحلة بعد',
    'tagCode': 'ZZ1',
  };

  test('the customer item model does not read the tag', () {
    final model = OrderItemModel.fromJson(serverItem);
    expect(model.toJson().containsKey('tagCode'), isFalse);
    expect(model.toEntity().toString(), isNot(contains('ZZ1')));
  });

  test('the admin item model reads the tag as tagCode', () {
    final item = AdminOrderItemModel.fromJson(serverItem).toEntity();
    expect(item.tagCode, 'ZZ1');
    expect(item.hasTag, isTrue);
  });

  test('a blank or missing tag means no tag', () {
    final blank = AdminOrderItemModel.fromJson({...serverItem, 'tagCode': ' '});
    final missing = AdminOrderItemModel.fromJson(
      {...serverItem}..remove('tagCode'),
    );
    expect(blank.toEntity().hasTag, isFalse);
    expect(missing.toEntity().hasTag, isFalse);
  });
}
