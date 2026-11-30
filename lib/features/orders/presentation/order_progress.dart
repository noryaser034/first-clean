import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:first_clean/features/orders/presentation/order_step_kind.dart';

class OrderProgress {
  OrderProgress(String statusName)
    : _statusName = statusName,
      current = _positions[StatusMapper.apiName(statusName)] ?? _unknown;

  static const _unknown = -1;

  static const _path = [
    StatusMapper.pending,
    StatusMapper.inProgress,
    StatusMapper.ready,
    StatusMapper.delivered,
  ];

  static const _positions = {
    StatusMapper.pending: 0,
    StatusMapper.inProgress: 1,
    StatusMapper.washing: 1,
    StatusMapper.ironing: 1,
    StatusMapper.ready: 2,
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
