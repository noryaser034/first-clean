import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_sheet.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_order_state.freezed.dart';

@freezed
sealed class AdminOrderState with _$AdminOrderState {
  const factory AdminOrderState.loading() = AdminOrderLoading;
  const factory AdminOrderState.loaded(
    AdminOrderSheet sheet, {
    @Default(false) bool isOrderPending,
    @Default(<int>{}) Set<int> pendingItems,
    Failure? actionFailure,
  }) = AdminOrderLoaded;
  const factory AdminOrderState.failed(Failure failure) = AdminOrderFailed;
}
