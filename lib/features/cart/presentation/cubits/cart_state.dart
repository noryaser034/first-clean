import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_state.freezed.dart';

@freezed
abstract class CartState with _$CartState {
  const CartState._();

  const factory CartState({
    @Default(<int, CartLine>{}) Map<int, CartLine> linesByServiceId,
  }) = _CartState;

  List<CartLine> get lines => linesByServiceId.values.toList();

  bool get hasDynamicPrice => lines.any((line) => line.isDynamicPrice);

  bool get isEmpty => linesByServiceId.isEmpty;

  int get pieces => lines.fold(0, (sum, line) => sum + line.quantity);

  double get estimateTotal => lines.fold(0, (sum, line) => sum + line.total);
}
