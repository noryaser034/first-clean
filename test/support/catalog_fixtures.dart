import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/di/injection.dart';

import 'fake_adapter.dart';

Map<String, Object> _service(int id, String name, double price, int days) => {
  'itemServiceID': id,
  'serviceName': name,
  'price': price,
  'durationDays': days,
};

final catalogBody = {
  'isSuccess': true,
  'data': [
    {
      'itemID': 1,
      'itemName': 'قميص',
      'services': [
        _service(0, 'غسيل وكوي', 25, 2),
        _service(1, 'غسيل فقط', 20, 1),
        _service(2, 'كوي فقط', 15, 1),
      ],
    },
    for (final (index, (name, price)) in const [
      ('فستان', 30.0),
      ('بنطلون', 15.0),
      ('بدلة', 60.0),
      ('بطانية', 80.0),
      ('ستارة', 50.0),
      ('جاكيت', 70.0),
    ].indexed)
      {
        'itemID': index + 2,
        'itemName': name,
        'services': [_service(index + 10, 'كوي فقط', price, 1)],
      },
    {'itemID': 9, 'itemName': 'شال', 'services': <Object>[]},
  ],
  'errorCode': null,
  'message': 'Items retrieved successfully',
};

FakeAdapter useCatalog({int status = 200, Object? body}) {
  final adapter = FakeAdapter({
    Endpoints.userItems: (status: status, body: body ?? catalogBody),
  });
  getIt<Dio>(instanceName: 'bareDio').httpClientAdapter = adapter;
  return adapter;
}
