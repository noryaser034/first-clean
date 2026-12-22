import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_item.freezed.dart';

@freezed
abstract class OrderItem with _$OrderItem {
  const OrderItem._();

  const factory OrderItem({
    required int orderItemID,
    required String itemName,
    required String serviceName,
    required int quantity,
    required double unitPrice,
    required double subTotal,
    required String statusName,
    DateTime? expectedDeliveryDate,
  }) = _OrderItem;

  bool get isAwaitingPrice => unitPrice == 0 && subTotal == 0;

  bool get hasLumpPrice => unitPrice == 0 && subTotal > 0;
}
