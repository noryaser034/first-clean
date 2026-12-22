import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';

import 'admin_json.dart';
import 'checkout_fixtures.dart';

import 'dart:async';

import 'fake_adapter.dart';

class AdminBackend {
  final orders = [
    orderJson(101, 210, 4, 'تم التسليم', person: 12),
    orderJson(102, 60, 1, 'جاري الاستلام', customer: 7),
    orderJson(103, 145, 3, 'جاري التسليم', person: 12),
    orderJson(104, 58.5, 2, 'تم الاستلام بواسطة المغسلة', person: 12),
    orderJson(105, 80, 1, 'جاري الاستلام', customer: 8),
  ];
  final addresses = [addressJson(5)];
  final tags = <Map<String, Object?>>[
    {'tagID': 1, 'tagCode': 'A1'},
    {'tagID': 2, 'tagCode': 'B1'},
  ];
  final assignedTags = <int, String>{};
  final requests = <(String, String, Object?)>[];
  final failing = <String>{};
  final rejecting = <String, String>{};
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
    if (rejecting[path] case final message?) {
      return (
        status: 400,
        body: {
          'isSuccess': false,
          'data': null,
          'errorCode': 'INVALID',
          'message': message,
        },
      );
    }
    _applyTagWrite(path, request.data);
    return (status: 200, body: envelope(_data(path)));
  }

  void _applyTagWrite(String path, Object? body) {
    if (body is! Map) return;
    if (path == Endpoints.adminCreateTag) {
      tags.add({'tagID': 10 + tags.length, 'tagCode': body['tagCode']});
    }
    if (path == Endpoints.adminAssignTag) {
      final tag = tags.firstWhere((tag) => tag['tagID'] == body['tagID']);
      assignedTags[body['orderItemID'] as int] = tag['tagCode']! as String;
      tags.remove(tag);
    }
  }

  Map<String, Object?> _tagged(Map<String, Object?> order) => {
    ...order,
    'items': [
      for (final item in (order['items']! as List).cast<Map<String, Object?>>())
        {...item, 'tagCode': assignedTags[item['orderItemID']]},
    ],
  };

  Object _data(String path) => switch (path) {
    Endpoints.adminOrders => orders,
    Endpoints.adminOrderStatuses => statusesJson([
      'جاري الاستلام',
      'تم الاستلام بواسطة المغسلة',
      'جاري التسليم',
      'تم التسليم',
    ]),
    Endpoints.adminOfflineStatuses => statusesJson([
      'جاري العمل عليه',
      'تم الانتهاء',
      'تم التسليم للعميل',
    ], first: 5),
    Endpoints.adminItemStatuses => statusesJson([
      'قيد الغسيل',
      'تم الغسيل',
      'تم الكي',
      'تم الانتهاء',
    ]),
    Endpoints.adminCreateOfflineOrder => {
      'orderID': 105,
      'customerID': 8,
      'totalAmount': 75,
    },
    Endpoints.adminPersons => [
      personJson(12, 'محمد', 'علي', '01012345678', 'User'),
      {
        ...personJson(13, 'سارة', 'حسن', '01155554444', 'User'),
        'email': 'sara@example.com',
      },
      personJson(14, 'منى', 'السيد', '01011112222', 'Admin'),
    ],
    '/api/Admin/Persons/GetById/12' => {
      ...personJson(12, 'محمد', 'علي', '01012345678', 'User'),
      'addresses': addresses,
    },
    Endpoints.adminAvailableTags => tags,
    '/api/Admin/Orders/GetDetails/104' => _tagged(
      orderDetailsJson(104, person: 12),
    ),
    '/api/Admin/Orders/GetDetails/105' => _tagged(
      orderDetailsJson(105, customer: 8),
    ),
    _ => true,
  };

  Object? sentTo(String path) =>
      requests.where((request) => request.$2 == path).lastOrNull?.$3;

  int count(String path) =>
      requests.where((request) => request.$2 == path).length;
}
