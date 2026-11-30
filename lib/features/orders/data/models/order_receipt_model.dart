import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_receipt_model.freezed.dart';
part 'order_receipt_model.g.dart';

@freezed
abstract class OrderReceiptModel with _$OrderReceiptModel {
  const OrderReceiptModel._();

  const factory OrderReceiptModel({
    required int orderID,
    required double subTotal,
    required double discountAmount,
    required double totalAmount,
  }) = _OrderReceiptModel;

  factory OrderReceiptModel.fromJson(Map<String, dynamic> json) =>
      _$OrderReceiptModelFromJson(json);

  OrderReceipt toEntity() => OrderReceipt(
    orderID: orderID,
    subTotal: subTotal,
    discountAmount: discountAmount,
    totalAmount: totalAmount,
  );
}
