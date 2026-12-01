import 'package:first_clean/core/utils/optional_id.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_order_summary_model.freezed.dart';
part 'admin_order_summary_model.g.dart';

@freezed
abstract class AdminOrderSummaryModel with _$AdminOrderSummaryModel {
  const AdminOrderSummaryModel._();

  const factory AdminOrderSummaryModel({
    required int orderID,
    required double totalAmount,
    @Default(0) int statusID,
    @Default('') String statusName,
    @OptionalId() int? personID,
    @OptionalId() int? customerID,
  }) = _AdminOrderSummaryModel;

  factory AdminOrderSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$AdminOrderSummaryModelFromJson(json);

  static List<AdminOrderSummaryModel> listFromJson(Object? json) => [
    for (final order in json! as List<dynamic>)
      AdminOrderSummaryModel.fromJson(order as Map<String, dynamic>),
  ];

  AdminOrderSummary toEntity() => AdminOrderSummary(
    orderID: orderID,
    totalAmount: totalAmount,
    statusID: statusID,
    statusName: statusName,
    personID: personID,
    customerID: customerID,
  );
}
