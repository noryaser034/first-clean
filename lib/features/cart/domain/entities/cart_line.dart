import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_line.freezed.dart';

@freezed
abstract class CartLine with _$CartLine {
  const CartLine._();

  const factory CartLine({
    required int itemServiceID,
    required String itemName,
    required String serviceName,
    required double price,
    required int durationDays,
    required int quantity,
    @Default(false) bool isDynamicPrice,
  }) = _CartLine;

  double get total => isDynamicPrice ? 0 : price * quantity;
}
