import 'package:first_clean/features/orders/data/models/new_order_item_model.dart';
import 'package:first_clean/features/orders/domain/entities/new_order.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_order_model.freezed.dart';
part 'new_order_model.g.dart';

@freezed
abstract class NewOrderModel with _$NewOrderModel {
  @JsonSerializable(explicitToJson: true)
  const factory NewOrderModel({
    required int addressID,
    required String couponCode,
    required List<NewOrderItemModel> items,
    @Default(false) bool agreedToDynamicPricing,
  }) = _NewOrderModel;

  factory NewOrderModel.fromEntity(NewOrder order) => NewOrderModel(
    addressID: order.addressID,
    couponCode: order.couponCode,
    items: [for (final item in order.items) NewOrderItemModel.fromEntity(item)],
    agreedToDynamicPricing: order.agreedToDynamicPricing,
  );

  factory NewOrderModel.fromJson(Map<String, dynamic> json) =>
      _$NewOrderModelFromJson(json);
}
