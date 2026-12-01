import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_order_summary.freezed.dart';

@freezed
abstract class AdminOrderSummary with _$AdminOrderSummary {
  const AdminOrderSummary._();

  const factory AdminOrderSummary({
    required int orderID,
    required double totalAmount,
    required int statusID,
    required String statusName,
    int? personID,
    int? customerID,
  }) = _AdminOrderSummary;

  bool get isOnline => personID != null;
}
