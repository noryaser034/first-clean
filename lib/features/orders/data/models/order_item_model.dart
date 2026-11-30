import 'package:first_clean/core/utils/server_date.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_item_model.freezed.dart';
part 'order_item_model.g.dart';

@freezed
abstract class OrderItemModel with _$OrderItemModel {
  const OrderItemModel._();

  const factory OrderItemModel({
    required int orderItemID,
    @Default('') String itemName,
    @Default('') String serviceName,
    @Default(0) int quantity,
    @Default(0) double unitPrice,
    @Default(0) double subTotal,
    @Default('') String statusName,
    @ServerDate() DateTime? expectedDeliveryDate,
  }) = _OrderItemModel;

  factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$OrderItemModelFromJson(json);

  OrderItem toEntity() => OrderItem(
    orderItemID: orderItemID,
    itemName: itemName,
    serviceName: serviceName,
    quantity: quantity,
    unitPrice: unitPrice,
    subTotal: subTotal,
    statusName: statusName,
    expectedDeliveryDate: expectedDeliveryDate,
  );
}
