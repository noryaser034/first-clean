import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'orders_state.freezed.dart';

@freezed
sealed class OrdersState with _$OrdersState {
  const factory OrdersState.loading() = OrdersLoading;
  const factory OrdersState.loaded(List<OrderSummary> orders) = OrdersLoaded;
  const factory OrdersState.failed(Failure failure) = OrdersFailed;
}
