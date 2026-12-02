abstract final class DemoCatalog {
  static const washAndIron = 'غسيل وكوي';
  static const ironOnly = 'كوي فقط';
  static const dryClean = 'تنظيف جاف';
  static const washOnly = 'غسيل فقط';

  static final items = [
    _item(1, 'قميص', [
      (101, washAndIron, 25.0, 2),
      (102, washOnly, 18.0, 1),
      (103, ironOnly, 10.0, 1),
    ]),
    _item(2, 'بنطلون', [(201, washAndIron, 30.0, 2), (202, ironOnly, 12.0, 1)]),
    _item(3, 'جاكت', [(301, dryClean, 75.0, 3), (302, ironOnly, 25.0, 1)]),
    _item(4, 'فستان', [(401, washAndIron, 60.0, 2), (402, dryClean, 90.0, 3)]),
    _item(5, 'بدلة كاملة', [
      (501, dryClean, 120.0, 3),
      (502, ironOnly, 45.0, 1),
    ]),
    _item(6, 'عباية', [(601, washAndIron, 50.0, 2), (602, ironOnly, 20.0, 1)]),
    _item(7, 'لحاف', [(701, washOnly, 150.0, 4)]),
    _item(8, 'ستارة', [(801, washAndIron, 80.0, 3)]),
    _item(9, 'كرافتة', const []),
  ];

  static double priceOf(Object? serviceId) {
    for (final item in items) {
      for (final service in item['services']! as List<Map<String, Object>>) {
        if (service['itemServiceID'] == serviceId) {
          return service['price']! as double;
        }
      }
    }
    return 0;
  }

  static Map<String, Object?> _item(
    int id,
    String name,
    List<(int, String, double, int)> services,
  ) => {
    'itemID': id,
    'itemName': name,
    'services': [
      for (final (serviceId, serviceName, price, days) in services)
        {
          'itemServiceID': serviceId,
          'serviceName': serviceName,
          'price': price,
          'durationDays': days,
        },
    ],
  };
}
