import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_statuses_state.freezed.dart';

@freezed
sealed class OrderStatusesState with _$OrderStatusesState {
  const OrderStatusesState._();

  const factory OrderStatusesState.idle() = OrderStatusesIdle;
  const factory OrderStatusesState.loading() = OrderStatusesLoading;
  const factory OrderStatusesState.loaded(List<OrderStatus> statuses) =
      OrderStatusesLoaded;
  const factory OrderStatusesState.failed(Failure failure) =
      OrderStatusesFailed;

  List<OrderStatus> get available => switch (this) {
    OrderStatusesLoaded(:final statuses) => statuses,
    _ => const [],
  };
}
