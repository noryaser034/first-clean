import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/config/endpoints.dart';

import 'demo_auth.dart';
import 'demo_catalog.dart';
import 'demo_checkout.dart';
import 'demo_orders.dart';
import 'demo_people.dart';

class DemoBackend implements HttpClientAdapter {
  static const _latency = Duration(milliseconds: 350);
  static const _placedOrderId = 1048;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(_latency);
    final body = {
      'isSuccess': true,
      'data': _data(options),
      'errorCode': null,
      'message': 'done',
    };
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  Object? _data(RequestOptions options) {
    final path = options.path;
    if (path == AuthApi.loginPath) return DemoAuth.login(options.data);
    if (path.startsWith('/api/User/Orders/GetDetails/') ||
        path.startsWith('/api/Admin/Orders/GetDetails/')) {
      return DemoOrders.details(int.parse(path.split('/').last));
    }
    if (path.startsWith('/api/Admin/Persons/GetById/')) {
      return DemoPeople.details(int.parse(path.split('/').last));
    }
    return switch (path) {
      Endpoints.userItems => DemoCatalog.items,
      Endpoints.myOrders => DemoOrders.customerOrders,
      Endpoints.myAddresses => DemoPeople.customerAddresses,
      Endpoints.adminOrders => DemoOrders.allOrders,
      Endpoints.adminOrderStatuses => DemoOrders.statusList(
        DemoOrders.orderStatuses,
      ),
      Endpoints.adminItemStatuses => DemoOrders.statusList(
        DemoOrders.itemStatuses,
      ),
      Endpoints.adminPersons => DemoPeople.persons,
      Endpoints.createOrder => DemoCheckout.receipt(
        _placedOrderId,
        options.data,
      ),
      Endpoints.adminCreateOfflineOrder => {'orderID': _placedOrderId},
      _ => true,
    };
  }

  @override
  void close({bool force = false}) {}
}
