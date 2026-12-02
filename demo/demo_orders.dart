import 'demo_catalog.dart';

typedef DemoLine = (String, String, int, double, String, int);

abstract final class DemoOrders {
  static const receiving = 'جاري الاستلام';
  static const atLaundry = 'تم الاستلام بواسطة المغسلة';
  static const delivering = 'جاري التسليم';
  static const delivered = 'تم التسليم';
  static const washing = 'قيد الغسيل';
  static const washed = 'تم الغسيل';
  static const ironed = 'تم الكي';
  static const finished = 'تم الانتهاء';

  static const orderStatuses = [receiving, atLaundry, delivering, delivered];
  static const itemStatuses = [washing, washed, ironed, finished];

  static final _orders = <int, (int?, int?, String, double, List<DemoLine>)>{
    1047: (
      21,
      null,
      receiving,
      0,
      [
        ('قميص', DemoCatalog.washAndIron, 3, 25, washing, 2),
        ('بدلة كاملة', DemoCatalog.dryClean, 1, 120, washing, 3),
      ],
    ),
    1046: (
      22,
      null,
      delivering,
      0,
      [
        ('فستان', DemoCatalog.dryClean, 2, 90, finished, 0),
        ('عباية', DemoCatalog.ironOnly, 2, 20, finished, 0),
      ],
    ),
    1045: (
      21,
      null,
      atLaundry,
      0.1,
      [
        ('قميص', DemoCatalog.washAndIron, 4, 25, ironed, 1),
        ('بنطلون', DemoCatalog.washAndIron, 2, 30, washed, 1),
        ('جاكت', DemoCatalog.dryClean, 1, 75, washing, 2),
      ],
    ),
    1044: (
      null,
      7,
      atLaundry,
      0,
      [
        ('لحاف', DemoCatalog.washOnly, 1, 150, washing, 3),
        ('ستارة', DemoCatalog.washAndIron, 2, 80, washed, 2),
      ],
    ),
    1043: (
      23,
      null,
      delivered,
      0,
      [('قميص', DemoCatalog.ironOnly, 6, 10, finished, -2)],
    ),
    1039: (
      21,
      null,
      delivered,
      0,
      [
        ('فستان', DemoCatalog.washAndIron, 1, 60, finished, -5),
        ('بنطلون', DemoCatalog.ironOnly, 3, 12, finished, -5),
      ],
    ),
  };

  static List<Map<String, Object?>> get allOrders => [
    for (final MapEntry(key: id, value: order) in _orders.entries)
      {
        'orderID': id,
        'personID': order.$1,
        'customerID': order.$2,
        'totalAmount': receipt(id)['totalAmount'],
        'statusID': orderStatuses.indexOf(order.$3) + 1,
        'statusName': order.$3,
      },
  ];

  static List<Map<String, Object>> statusList(List<String> names) => [
    for (final (index, name) in names.indexed)
      {'statusID': index + 1, 'statusName': name},
  ];

  static List<Map<String, Object?>> get customerOrders =>
      allOrders.where((order) => order['personID'] == 21).toList();

  static Map<String, Object?> receipt(int orderId) {
    final order = _orders[orderId] ?? _orders[1047]!;
    final subTotal = order.$5.fold(0.0, (sum, line) => sum + line.$3 * line.$4);
    final discount = subTotal * order.$4;
    return {
      'orderID': orderId,
      'subTotal': subTotal,
      'discountAmount': discount,
      'totalAmount': subTotal - discount,
    };
  }

  static Map<String, Object?> details(int orderId) {
    final order = _orders[orderId] ?? _orders[1047]!;
    return {
      ...receipt(orderId),
      'personID': order.$1,
      'customerID': order.$2,
      'statusID': orderStatuses.indexOf(order.$3) + 1,
      'statusName': order.$3,
      'items': [
        for (final (index, line) in order.$5.indexed)
          _line(orderId, index, line),
      ],
    };
  }

  static Map<String, Object?> _line(int orderId, int index, DemoLine line) {
    final (item, service, quantity, price, status, days) = line;
    final due = DateTime.now().add(Duration(days: days));
    return {
      'orderItemID': orderId * 10 + index,
      'itemName': item,
      'serviceName': service,
      'quantity': quantity,
      'unitPrice': price,
      'subTotal': quantity * price,
      'expectedDeliveryDate': DateTime(
        due.year,
        due.month,
        due.day,
        18,
      ).toUtc().toIso8601String(),
      'statusID': itemStatuses.indexOf(status) + 1,
      'statusName': status,
    };
  }
}
