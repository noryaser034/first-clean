import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';

import 'checkout_fixtures.dart';
import 'fake_adapter.dart';

Map<String, Object?> orderJson(int id, double total, String status) => {
  'orderID': id,
  'totalAmount': total,
  'statusID': 1,
  'statusName': status,
};

final fullDetailsJson = {
  ...receiptJson,
  'statusID': 2,
  'statusName': 'تم الاستلام بواسطة المغسلة',
  'items': [
    {
      'orderItemID': 201,
      'itemName': 'قميص',
      'serviceName': 'غسيل وكوي',
      'quantity': 2,
      'unitPrice': 25,
      'subTotal': 50,
      'expectedDeliveryDate': '2026-11-30T12:00:00',
      'statusName': 'قيد الغسيل',
    },
    {
      'orderItemID': 202,
      'itemName': 'بنطلون',
      'serviceName': 'كوي فقط',
      'quantity': 1,
      'unitPrice': 15,
      'subTotal': 15,
      'statusName': 'Lost',
    },
  ],
};

class OrdersBackend {
  List<Object?> orders = [
    orderJson(98, 120, 'تم التسليم'),
    orderJson(104, 58.5, 'تم الاستلام بواسطة المغسلة'),
    orderJson(91, 1061.5, 'جاري الاستلام'),
  ];
  final addresses = [addressJson(5), addressJson(3, landmark: 'مترو')];
  int status = 200;
  int loads = 0;

  late final adapter = FakeAdapter.responding(_reply);

  Future<Reply> _reply(RequestOptions request) async {
    switch (request.path) {
      case Endpoints.myOrders:
        loads++;
        return (
          status: status,
          body: status == 200 ? envelope(orders) : {'message': 'boom'},
        );
      case Endpoints.myAddresses:
        return (status: 200, body: envelope(addresses));
      case '/api/User/Orders/GetDetails/104':
        return (status: 200, body: envelope(fullDetailsJson));
      default:
        return (
          status: 400,
          body: {'message': OrderErrors.orderNotFound, 'data': null},
        );
    }
  }
}
