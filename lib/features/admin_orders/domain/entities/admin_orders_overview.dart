import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_orders_overview.freezed.dart';

@freezed
abstract class AdminOrdersOverview with _$AdminOrdersOverview {
  const factory AdminOrdersOverview({
    required List<AdminOrderSummary> orders,
    required List<OrderStatus> statuses,
  }) = _AdminOrdersOverview;
}
