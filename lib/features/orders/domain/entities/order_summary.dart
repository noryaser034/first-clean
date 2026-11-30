import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_summary.freezed.dart';

@freezed
abstract class OrderSummary with _$OrderSummary {
  const factory OrderSummary({
    required int orderID,
    required double totalAmount,
    required String statusName,
  }) = _OrderSummary;
}
