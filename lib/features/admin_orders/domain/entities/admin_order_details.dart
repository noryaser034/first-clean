import 'package:first_clean/features/admin_orders/domain/entities/admin_order_item.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_order_details.freezed.dart';

@freezed
abstract class AdminOrderDetails with _$AdminOrderDetails {
  const AdminOrderDetails._();

  const factory AdminOrderDetails({
    required OrderReceipt receipt,
    required String statusName,
    required List<AdminOrderItem> items,
    int? personID,
    int? customerID,
  }) = _AdminOrderDetails;

  bool get isOnline => personID != null;

  String? itemStatus(int orderItemID) => items
      .where((item) => item.orderItemID == orderItemID)
      .firstOrNull
      ?.item
      .statusName;

  AdminOrderDetails withItemStatus(int orderItemID, String statusName) =>
      copyWith(
        items: [
          for (final item in items)
            item.orderItemID == orderItemID
                ? item.withStatus(statusName)
                : item,
        ],
      );
}
