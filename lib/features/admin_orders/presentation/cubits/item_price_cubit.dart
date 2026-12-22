import 'package:first_clean/features/admin_orders/domain/usecases/update_item_price.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_price_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ItemPriceCubit extends Cubit<ItemPriceState> {
  ItemPriceCubit(
    this._updatePrice,
    @factoryParam this._orderId,
    @factoryParam this._orderItemId,
  ) : super(const ItemPriceState.idle());

  final UpdateItemPrice _updatePrice;
  final int _orderId;
  final int _orderItemId;

  Future<void> save(double newPrice) async {
    if (state.isBusy) return;
    emit(const ItemPriceState.saving());
    final result = await _updatePrice(_orderId, _orderItemId, newPrice);
    if (isClosed) return;
    emit(
      result.match(ItemPriceState.failed, (_) => const ItemPriceState.saved()),
    );
  }
}
