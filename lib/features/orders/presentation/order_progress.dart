import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/features/orders/presentation/order_step_kind.dart';

class OrderProgress {
  OrderProgress(String statusName)
    : _statusName = statusName,
      current = _positions[StatusMapper.apiName(statusName)] ?? _unknown;

  static const _unknown = -1;

  static const _path = [
    StatusMapper.receiving,
    StatusMapper.atLaundry,
    StatusMapper.delivering,
    StatusMapper.delivered,
  ];

  static const _positions = {
    StatusMapper.receiving: 0,
    StatusMapper.atLaundry: 1,
    StatusMapper.delivering: 2,
    StatusMapper.delivered: 3,
  };

  final String _statusName;
  final int current;

  int get length => _path.length;

  int get last => length - 1;

  String label(int index) =>
      StatusMapper.style(index == current ? _statusName : _path[index]).label;

  bool isReached(int index) => index <= current;

  OrderStepKind kind(int index) {
    if (index > current) return OrderStepKind.upcoming;
    return index < current || index == last
        ? OrderStepKind.done
        : OrderStepKind.current;
  }
}
