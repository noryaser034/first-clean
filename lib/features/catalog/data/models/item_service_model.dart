import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_service_model.freezed.dart';
part 'item_service_model.g.dart';

@freezed
abstract class ItemServiceModel with _$ItemServiceModel {
  const ItemServiceModel._();

  const factory ItemServiceModel({
    required int itemServiceID,
    required String serviceName,
    required double price,
    required int durationDays,
    @Default(false) bool isDynamicPrice,
  }) = _ItemServiceModel;

  factory ItemServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ItemServiceModelFromJson(json);

  ItemService toEntity() => ItemService(
    itemServiceID: itemServiceID,
    serviceName: serviceName,
    price: price,
    durationDays: durationDays,
    isDynamicPrice: isDynamicPrice,
  );
}
