import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_order_item.freezed.dart';

@freezed
abstract class NewOrderItem with _$NewOrderItem {
  const factory NewOrderItem({
    required int itemServiceID,
    required int quantity,
  }) = _NewOrderItem;
}
