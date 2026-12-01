import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';

class AdminOrderStats {
  AdminOrderStats(List<AdminOrderSummary> orders)
    : count = orders.length,
      pending = orders.where(_isPending).length,
      online = orders.where((order) => order.isOnline).length;

  final int count;
  final int pending;
  final int online;

  static bool _isPending(AdminOrderSummary order) =>
      StatusMapper.apiName(order.statusName) == StatusMapper.firstOrderStage;
}
