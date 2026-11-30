import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  void add(CartLine line) {
    final current = state.linesByServiceId[line.itemServiceID]?.quantity ?? 0;
    _put(line.copyWith(quantity: current + line.quantity));
  }

  void updateQuantity(int itemServiceID, int quantity) {
    if (quantity < 1) return remove(itemServiceID);
    final line = state.linesByServiceId[itemServiceID];
    if (line != null) _put(line.copyWith(quantity: quantity));
  }

  void remove(int itemServiceID) => emit(
    CartState(
      linesByServiceId: {...state.linesByServiceId}..remove(itemServiceID),
    ),
  );

  void clear() => emit(const CartState());

  void _put(CartLine line) => emit(
    CartState(
      linesByServiceId: {...state.linesByServiceId, line.itemServiceID: line},
    ),
  );
}
