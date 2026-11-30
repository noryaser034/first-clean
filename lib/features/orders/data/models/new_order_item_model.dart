import 'package:first_clean/features/orders/domain/entities/new_order_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_order_item_model.freezed.dart';
part 'new_order_item_model.g.dart';

@freezed
abstract class NewOrderItemModel with _$NewOrderItemModel {
  const factory NewOrderItemModel({
    required int itemServiceID,
    required int quantity,
  }) = _NewOrderItemModel;

  factory NewOrderItemModel.fromEntity(NewOrderItem item) => NewOrderItemModel(
    itemServiceID: item.itemServiceID,
    quantity: item.quantity,
  );

  factory NewOrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$NewOrderItemModelFromJson(json);
}
