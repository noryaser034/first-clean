import 'package:first_clean/core/utils/arabic_text.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_source.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'orders_filter_state.freezed.dart';

@freezed
abstract class OrdersFilterState with _$OrdersFilterState {
  const OrdersFilterState._();

  const factory OrdersFilterState({
    @Default(OrderSource.all) OrderSource source,
    @Default('') String query,
    @Default(false) bool isSearching,
    int? statusId,
  }) = _OrdersFilterState;

  static final _notDigit = RegExp('[^0-9]');

  List<AdminOrderSummary> apply(List<AdminOrderSummary> orders) =>
      orders.where(_matches).toList();

  bool _matches(AdminOrderSummary order) =>
      _matchesSource(order) &&
      (statusId == null || order.statusID == statusId) &&
      '${order.orderID}'.contains(_number);

  bool _matchesSource(AdminOrderSummary order) => switch (source) {
    OrderSource.all => true,
    OrderSource.online => order.isOnline,
    OrderSource.offline => !order.isOnline,
  };

  String get _number =>
      ArabicText.westernDigits(query).replaceAll(_notDigit, '');
}
