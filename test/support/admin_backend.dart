import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';

import 'checkout_fixtures.dart';

import 'dart:async';

import 'fake_adapter.dart';

Map<String, Object?> _order(
  int id,
  double total,
  int statusId,
  String status, {
  int? person,
  int? customer,
}) => {
  'orderID': id,
  'personID': person,
  'customerID': customer,
  'totalAmount': total,
  'statusID': statusId,
  'statusName': status,
};

List<Map<String, Object>> _statuses(List<String> names) => [
  for (final (index, name) in names.indexed)
    {'statusID': index + 1, 'statusName': name},
];

Map<String, Object?> _item(
  int id,
  String item,
  String service,
  int quantity,
  double price,
  String date,
  String status,
) => {
  'orderItemID': id,
  'itemID': 1,
  'itemName': item,
  'itemServiceID': id,
  'serviceName': service,
  'quantity': quantity,
  'unitPrice': price,
  'subTotal': price * quantity,
  'durationDays': 2,
  'expectedDeliveryDate': date,
  'statusID': 2,
  'statusName': status,
};

class AdminBackend {
  final orders = [
    _order(101, 210, 4, 'تم التسليم', person: 12),
    _order(102, 60, 1, 'جاري الاستلام', customer: 7),
    _order(103, 145, 3, 'جاهز', person: 12),
    _order(104, 58.5, 2, 'جاري التنفيذ', person: 12),
    _order(105, 80, 1, 'جاري الاستلام', customer: 8),
  ];
  final addresses = [addressJson(5)];
  final requests = <(String, String, Object?)>[];
  final failing = <String>{};
  Completer<void>? gate;
  int personID = 12;

  late final adapter = FakeAdapter.responding(_reply);

  Future<Reply> _reply(RequestOptions request) async {
    final path = request.path;
    requests.add((request.method, path, request.data));
    if (request.method == 'PUT') await gate?.future;
    if (failing.contains(path)) {
      return (status: 500, body: {'message': 'boom', 'innerException': ''});
    }
    return (status: 200, body: envelope(_data(path)));
  }

  Object _data(String path) => switch (path) {
    Endpoints.adminOrders => orders,
    Endpoints.adminOrderStatuses => _statuses([
      'جاري الاستلام',
      'جاري التنفيذ',
      'جاهز',
      'تم التسليم',
    ]),
    Endpoints.adminItemStatuses => _statuses([
      'جاري الاستلام',
      'قيد الغسيل',
      'قيد الكي',
      'جاهز',
    ]),
    Endpoints.adminCreateOfflineOrder => {
      'orderID': 105,
      'customerID': 8,
      'totalAmount': 75,
    },
    '/api/Admin/Persons/GetById/12' => {
      'personID': 12,
      'firstName': 'محمد',
      'lastName': 'علي',
      'email': '01012345678@firstclean.invalid',
      'role': 'User',
      'phoneNumber': '01012345678',
      'addresses': addresses,
    },
    '/api/Admin/Orders/GetDetails/104' => _details(104, person: 12),
    '/api/Admin/Orders/GetDetails/105' => _details(105, customer: 8),
    _ => true,
  };

  Map<String, Object?> _details(int id, {int? person, int? customer}) => {
    'orderID': id,
    'personID': person,
    'customerID': customer,
    'subTotal': 65,
    'discountAmount': 6.5,
    'totalAmount': 58.5,
    'statusID': 2,
    'statusName': 'جاري التنفيذ',
    'items': [
      _item(
        201,
        'قميص',
        'غسيل وكوي',
        2,
        25,
        '2026-11-30T12:00:00',
        'قيد الغسيل',
      ),
      _item(202, 'بنطلون', 'كوي فقط', 1, 15, '2026-11-29T12:00:00', 'جاهز'),
    ],
  };

  Object? sentTo(String path) =>
      requests.where((request) => request.$2 == path).lastOrNull?.$3;

  int count(String path) =>
      requests.where((request) => request.$2 == path).length;
}
