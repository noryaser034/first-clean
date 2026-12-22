import 'package:first_clean/features/admin_orders/domain/entities/offline_order.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/create_offline_order.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_status.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:first_clean/features/orders/domain/entities/new_order_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class OfflineOrderCubit extends Cubit<OfflineOrderState> {
  OfflineOrderCubit(this._createOrder) : super(const OfflineOrderState());

  final CreateOfflineOrder _createOrder;

  void selectItem(Item item) =>
      emit(state.copyWith(item: item, service: item.services.first));

  void selectService(ItemService service) =>
      emit(state.copyWith(service: service));

  void add(Item item, ItemService service) {
    final added = state.lines
        .where((line) => line.itemServiceID == service.itemServiceID)
        .firstOrNull;
    final quantity = (added?.quantity ?? 0) + 1;
    final line = CartLine(
      itemServiceID: service.itemServiceID,
      itemName: item.itemName,
      serviceName: service.serviceName,
      price: service.price,
      durationDays: service.durationDays,
      quantity: quantity,
    );
    emit(
      state.copyWith(
        lines: added == null
            ? [...state.lines, line]
            : [for (final other in state.lines) other == added ? line : other],
      ),
    );
  }

  void changeQuantity(int itemServiceID, int quantity) {
    if (quantity < 1) return remove(itemServiceID);
    emit(
      state.copyWith(
        lines: [
          for (final line in state.lines)
            line.itemServiceID == itemServiceID
                ? line.copyWith(quantity: quantity)
                : line,
        ],
      ),
    );
  }

  void remove(int itemServiceID) => emit(
    state.copyWith(
      lines: [
        for (final line in state.lines)
          if (line.itemServiceID != itemServiceID) line,
      ],
    ),
  );

  Future<void> create({
    required String fullName,
    required String phoneNumber,
    required String address,
  }) async {
    if (state.isBusy || state.lines.isEmpty) return;
    emit(state.copyWith(status: const OfflineStatus.submitting()));
    final result = await _createOrder(
      OfflineOrder(
        fullName: fullName,
        phoneNumber: phoneNumber,
        address: address,
        items: [
          for (final line in state.lines)
            NewOrderItem(
              itemServiceID: line.itemServiceID,
              quantity: line.quantity,
            ),
        ],
      ),
    );
    if (isClosed) return;
    final status = result.match(OfflineStatus.failed, OfflineStatus.created);
    emit(state.copyWith(status: status));
  }
}
