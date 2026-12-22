import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_order_item.freezed.dart';

@freezed
abstract class AdminOrderItem with _$AdminOrderItem {
  const AdminOrderItem._();

  const factory AdminOrderItem({required OrderItem item, String? tagCode}) =
      _AdminOrderItem;

  int get orderItemID => item.orderItemID;

  bool get hasTag => tagCode != null;

  AdminOrderItem withStatus(String statusName) =>
      copyWith(item: item.copyWith(statusName: statusName));
}
