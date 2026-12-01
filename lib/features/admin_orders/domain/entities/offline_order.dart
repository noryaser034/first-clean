import 'package:first_clean/features/orders/domain/entities/new_order_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_order.freezed.dart';

@freezed
abstract class OfflineOrder with _$OfflineOrder {
  const factory OfflineOrder({
    required String fullName,
    required String phoneNumber,
    required String address,
    required List<NewOrderItem> items,
  }) = _OfflineOrder;
}
