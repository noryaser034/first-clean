import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_receipt.freezed.dart';

@freezed
abstract class OrderReceipt with _$OrderReceipt {
  const factory OrderReceipt({
    required int orderID,
    required double subTotal,
    required double discountAmount,
    required double totalAmount,
  }) = _OrderReceipt;
}
