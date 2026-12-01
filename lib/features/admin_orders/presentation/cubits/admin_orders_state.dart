import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_orders_overview.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_orders_state.freezed.dart';

@freezed
sealed class AdminOrdersState with _$AdminOrdersState {
  const factory AdminOrdersState.loading() = AdminOrdersLoading;
  const factory AdminOrdersState.loaded(AdminOrdersOverview overview) =
      AdminOrdersLoaded;
  const factory AdminOrdersState.failed(Failure failure) = AdminOrdersFailed;
}
