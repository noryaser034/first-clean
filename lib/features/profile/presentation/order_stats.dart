import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';

class OrderStats {
  OrderStats(List<OrderSummary> orders)
    : count = orders.length,
      active = orders.where(_isActive).length,
      total = orders.fold(0, (sum, order) => sum + order.totalAmount);

  final int count;
  final int active;
  final double total;

  static bool _isActive(OrderSummary order) =>
      StatusMapper.apiName(order.statusName) != StatusMapper.delivered;
}
