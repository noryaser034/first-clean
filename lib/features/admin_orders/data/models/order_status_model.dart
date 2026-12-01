import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_status_model.freezed.dart';
part 'order_status_model.g.dart';

@freezed
abstract class OrderStatusModel with _$OrderStatusModel {
  const OrderStatusModel._();

  const factory OrderStatusModel({
    required int statusID,
    required String statusName,
  }) = _OrderStatusModel;

  factory OrderStatusModel.fromJson(Map<String, dynamic> json) =>
      _$OrderStatusModelFromJson(json);

  static List<OrderStatusModel> listFromJson(Object? json) => [
    for (final status in json! as List<dynamic>)
      OrderStatusModel.fromJson(status as Map<String, dynamic>),
  ];

  OrderStatus toEntity() =>
      OrderStatus(statusID: statusID, statusName: statusName);
}
