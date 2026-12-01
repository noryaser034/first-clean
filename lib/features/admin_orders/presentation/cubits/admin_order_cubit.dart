import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/get_admin_order.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/update_item_status.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/update_order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_changes.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AdminOrderCubit extends Cubit<AdminOrderState> {
  AdminOrderCubit(
    this._getOrder,
    this._updateStatus,
    this._updateItemStatus,
    @factoryParam this._orderId,
  ) : super(const AdminOrderState.loading());

  final GetAdminOrder _getOrder;
  final UpdateOrderStatus _updateStatus;
  final UpdateItemStatus _updateItemStatus;
  final int _orderId;
  int _changes = 0;

  Future<void> load() async {
    final changes = _changes;
    if (_loaded == null) emit(const AdminOrderState.loading());
    final result = await _getOrder(_orderId);
    if (isClosed || changes != _changes || _hasPending) return;
    emit(result.match(AdminOrderState.failed, AdminOrderState.loaded));
  }

  Future<void> changeStatus(OrderStatus status) async {
    final current = _loaded;
    final previous = current?.sheet.details.statusName;
    if (current == null || current.isOrderPending) return;
    if (previous == null || previous == status.statusName) return;
    _changes++;
    emit(current.withStatus(status.statusName).copyWith(isOrderPending: true));
    final result = await _updateStatus(_orderId, status);
    final latest = _loaded;
    if (isClosed || latest == null) return;
    final settled = result.match((_) => latest.withStatus(previous), (_) {
      return latest;
    });
    emit(
      settled.copyWith(
        isOrderPending: false,
        actionFailure: result.getLeft().toNullable(),
      ),
    );
  }

  Future<void> changeItemStatus(int itemId, OrderStatus status) async {
    final current = _loaded;
    final previous = current?.sheet.details.itemStatus(itemId);
    if (current == null || current.pendingItems.contains(itemId)) return;
    if (previous == null || previous == status.statusName) return;
    _changes++;
    emit(
      current
          .withItemStatus(itemId, status.statusName)
          .copyWith(pendingItems: {...current.pendingItems, itemId}),
    );
    final result = await _updateItemStatus(itemId, status);
    final latest = _loaded;
    if (isClosed || latest == null) return;
    final settled = result.match(
      (_) => latest.withItemStatus(itemId, previous),
      (_) => latest,
    );
    emit(
      settled.copyWith(
        pendingItems: {...latest.pendingItems}..remove(itemId),
        actionFailure: result.getLeft().toNullable(),
      ),
    );
  }

  AdminOrderLoaded? get _loaded => switch (state) {
    final AdminOrderLoaded loaded => loaded,
    _ => null,
  };

  bool get _hasPending {
    final loaded = _loaded;
    return loaded != null &&
        (loaded.isOrderPending || loaded.pendingItems.isNotEmpty);
  }
}
