import 'demo_catalog.dart';

abstract final class DemoCheckout {
  static const couponRate = 0.1;

  static Map<String, Object?> receipt(int orderId, Object? request) {
    final order = request is Map ? request : const {};
    final lines = order['items'] is List ? order['items'] as List : const [];
    final subTotal = lines.whereType<Map>().fold(
      0.0,
      (sum, line) =>
          sum +
          DemoCatalog.priceOf(line['itemServiceID']) *
              (line['quantity'] as num? ?? 0),
    );
    final hasCoupon = '${order['couponCode'] ?? ''}'.isNotEmpty;
    final discount = hasCoupon ? subTotal * couponRate : 0.0;
    return {
      'orderID': orderId,
      'subTotal': subTotal,
      'discountAmount': discount,
      'totalAmount': subTotal - discount,
    };
  }
}
