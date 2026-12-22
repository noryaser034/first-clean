import 'package:first_clean/core/utils/optional_id.dart';
import 'package:first_clean/features/admin_orders/data/models/admin_order_item_model.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_order_details_model.freezed.dart';
part 'admin_order_details_model.g.dart';

@freezed
abstract class AdminOrderDetailsModel with _$AdminOrderDetailsModel {
  const AdminOrderDetailsModel._();

  const factory AdminOrderDetailsModel({
    required int orderID,
    required double subTotal,
    required double discountAmount,
    required double totalAmount,
    @Default('') String statusName,
    @Default(<AdminOrderItemModel>[]) List<AdminOrderItemModel> items,
    @OptionalId() int? personID,
    @OptionalId() int? customerID,
  }) = _AdminOrderDetailsModel;

  factory AdminOrderDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$AdminOrderDetailsModelFromJson(json);

  AdminOrderDetails toEntity() => AdminOrderDetails(
    receipt: OrderReceipt(
      orderID: orderID,
      subTotal: subTotal,
      discountAmount: discountAmount,
      totalAmount: totalAmount,
    ),
    statusName: statusName,
    items: [for (final item in items) item.toEntity()],
    personID: personID,
    customerID: customerID,
  );
}
