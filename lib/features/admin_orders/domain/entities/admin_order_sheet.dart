import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_order_sheet.freezed.dart';

@freezed
abstract class AdminOrderSheet with _$AdminOrderSheet {
  const factory AdminOrderSheet({
    required AdminOrderDetails details,
    required List<OrderStatus> itemStatuses,
    @Default(<int>{}) Set<int> dynamicItemIds,
  }) = _AdminOrderSheet;
}
