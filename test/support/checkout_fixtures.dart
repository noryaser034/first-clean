import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/features/addresses/domain/entities/new_address.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';

import 'fake_adapter.dart';

const newAddress = NewAddress(
  phoneNumber: '01012345678',
  streetName: 'شارع التحرير',
  area: 'الدقي',
  buildingNumber: '12',
  apartmentNumber: '4',
);

const receiptJson = {
  'orderID': 104,
  'subTotal': 65,
  'discountAmount': 6.5,
  'totalAmount': 58.5,
};

const receipt = OrderReceipt(
  orderID: 104,
  subTotal: 65,
  discountAmount: 6.5,
  totalAmount: 58.5,
);

CartLine cartLine(int id, double price, int quantity) => CartLine(
  itemServiceID: id,
  itemName: 'قميص',
  serviceName: 'كوي فقط',
  price: price,
  durationDays: 1,
  quantity: quantity,
);

Map<String, Object?> addressJson(int id, {String? landmark}) => {
  'addressID': id,
  'phoneNumber': '01012345678',
  'streetName': 'شارع $id',
  'area': 'الدقي',
  'buildingNumber': '12',
  'apartmentNumber': '4',
  'landmark': landmark,
};

Map<String, Object?> envelope(Object data) => {
  'isSuccess': true,
  'data': data,
  'errorCode': null,
  'message': 'done',
};

final detailsJson = {
  ...receiptJson,
  'statusID': 1,
  'statusName': 'جاري الاستلام',
  'items': [
    {'orderItemID': 1, 'expectedDeliveryDate': '2026-11-30T18:00:00'},
    {'orderItemID': 2, 'expectedDeliveryDate': '2026-11-29T18:00:00'},
  ],
};

class CheckoutBackend {
  final addresses = [addressJson(5), addressJson(3)];
  final orders = <Object?>[];
  Reply orderReply = (status: 200, body: envelope(receiptJson));

  late final adapter = FakeAdapter.responding(_reply);

  Future<Reply> _reply(RequestOptions request) async {
    switch (request.path) {
      case Endpoints.createAddress:
        addresses.add(addressJson(9, landmark: 'مترو'));
        return (status: 200, body: envelope(true));
      case Endpoints.myAddresses:
        return (status: 200, body: envelope(addresses));
      case Endpoints.createOrder:
        orders.add(request.data);
        return orderReply;
      default:
        return (status: 200, body: envelope(detailsJson));
    }
  }
}
