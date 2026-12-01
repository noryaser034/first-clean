import 'package:first_clean/features/admin_orders/presentation/cubits/offline_status.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_order_state.freezed.dart';

@freezed
abstract class OfflineOrderState with _$OfflineOrderState {
  const OfflineOrderState._();

  const factory OfflineOrderState({
    @Default(<CartLine>[]) List<CartLine> lines,
    @Default(OfflineStatus.editing()) OfflineStatus status,
    Item? item,
    ItemService? service,
  }) = _OfflineOrderState;

  int get pieces => lines.fold(0, (sum, line) => sum + line.quantity);

  double get estimate => lines.fold(0, (sum, line) => sum + line.total);

  bool get isBusy => status is OfflineSubmitting || status is OfflineCreated;
}
