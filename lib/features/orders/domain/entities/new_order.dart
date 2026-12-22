import 'package:first_clean/features/orders/domain/entities/new_order_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_order.freezed.dart';

@freezed
abstract class NewOrder with _$NewOrder {
  const factory NewOrder({
    required int addressID,
    required String couponCode,
    required List<NewOrderItem> items,
    @Default(false) bool agreedToDynamicPricing,
  }) = _NewOrder;
}
