import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/entities/order_details.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_details_state.freezed.dart';

@freezed
sealed class OrderDetailsState with _$OrderDetailsState {
  const factory OrderDetailsState.loading() = OrderDetailsLoading;
  const factory OrderDetailsState.loaded(OrderDetails details) =
      OrderDetailsLoaded;
  const factory OrderDetailsState.failed(Failure failure) = OrderDetailsFailed;
}
