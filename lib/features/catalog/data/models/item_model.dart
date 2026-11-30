import 'package:first_clean/features/catalog/data/models/item_service_model.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_model.freezed.dart';
part 'item_model.g.dart';

@freezed
abstract class ItemModel with _$ItemModel {
  const ItemModel._();

  const factory ItemModel({
    required int itemID,
    required String itemName,
    @Default(<ItemServiceModel>[]) List<ItemServiceModel> services,
  }) = _ItemModel;

  factory ItemModel.fromJson(Map<String, dynamic> json) =>
      _$ItemModelFromJson(json);

  static List<ItemModel> listFromJson(Object? json) => [
    for (final item in json! as List<dynamic>)
      ItemModel.fromJson(item as Map<String, dynamic>),
  ];

  Item toEntity() => Item(
    itemID: itemID,
    itemName: itemName,
    services: [for (final service in services) service.toEntity()],
  );
}
