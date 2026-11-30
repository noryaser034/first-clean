import 'package:first_clean/features/orders/data/models/order_item_model.dart';
import 'package:first_clean/features/orders/domain/entities/order_details.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_details_model.freezed.dart';
part 'order_details_model.g.dart';

@freezed
abstract class OrderDetailsModel with _$OrderDetailsModel {
  const OrderDetailsModel._();

  const factory OrderDetailsModel({
    required int orderID,
    required double subTotal,
    required double discountAmount,
    required double totalAmount,
    @Default('') String statusName,
    @Default(<OrderItemModel>[]) List<OrderItemModel> items,
  }) = _OrderDetailsModel;

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsModelFromJson(json);

  OrderDetails toEntity() => OrderDetails(
    receipt: OrderReceipt(
      orderID: orderID,
      subTotal: subTotal,
      discountAmount: discountAmount,
      totalAmount: totalAmount,
    ),
    statusName: statusName,
    items: [for (final item in items) item.toEntity()],
  );
}
