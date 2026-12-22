import 'package:first_clean/core/utils/server_date.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_item.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_order_item_model.freezed.dart';
part 'admin_order_item_model.g.dart';

@freezed
abstract class AdminOrderItemModel with _$AdminOrderItemModel {
  const AdminOrderItemModel._();

  const factory AdminOrderItemModel({
    required int orderItemID,
    @Default('') String itemName,
    @Default('') String serviceName,
    @Default(0) int quantity,
    @Default(0) double unitPrice,
    @Default(0) double subTotal,
    @Default('') String statusName,
    @ServerDate() DateTime? expectedDeliveryDate,
    String? tagCode,
  }) = _AdminOrderItemModel;

  factory AdminOrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$AdminOrderItemModelFromJson(json);

  AdminOrderItem toEntity() => AdminOrderItem(
    item: OrderItem(
      orderItemID: orderItemID,
      itemName: itemName,
      serviceName: serviceName,
      quantity: quantity,
      unitPrice: unitPrice,
      subTotal: subTotal,
      statusName: statusName,
      expectedDeliveryDate: expectedDeliveryDate,
    ),
    tagCode: _cleanTagCode,
  );

  String? get _cleanTagCode {
    final code = tagCode?.trim();
    return code == null || code.isEmpty ? null : code;
  }
}
