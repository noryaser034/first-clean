import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_summary_model.freezed.dart';
part 'order_summary_model.g.dart';

@freezed
abstract class OrderSummaryModel with _$OrderSummaryModel {
  const OrderSummaryModel._();

  const factory OrderSummaryModel({
    required int orderID,
    required double totalAmount,
    @Default('') String statusName,
  }) = _OrderSummaryModel;

  factory OrderSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$OrderSummaryModelFromJson(json);

  static List<OrderSummaryModel> listFromJson(Object? json) => [
    for (final order in json! as List<dynamic>)
      OrderSummaryModel.fromJson(order as Map<String, dynamic>),
  ];

  OrderSummary toEntity() => OrderSummary(
    orderID: orderID,
    totalAmount: totalAmount,
    statusName: statusName,
  );
}
