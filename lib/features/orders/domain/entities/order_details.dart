import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_details.freezed.dart';

@freezed
abstract class OrderDetails with _$OrderDetails {
  const OrderDetails._();

  const factory OrderDetails({
    required OrderReceipt receipt,
    required String statusName,
    required List<OrderItem> items,
  }) = _OrderDetails;

  DateTime? get nearestDelivery {
    final dates = [for (final item in items) ?item.expectedDeliveryDate];
    return dates.isEmpty ? null : dates.reduce((a, b) => a.isBefore(b) ? a : b);
  }
}
