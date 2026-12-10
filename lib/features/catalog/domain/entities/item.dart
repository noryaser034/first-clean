import 'dart:math';

import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item.freezed.dart';

@freezed
abstract class Item with _$Item {
  const Item._();

  const factory Item({
    required int itemID,
    required String itemName,
    required List<ItemService> services,
  }) = _Item;

  Item get orderable => copyWith(
    services: services.where((service) => service.isForCustomers).toList(),
  );

  bool get isDynamicOnly =>
      services.any((service) => service.isDynamicPrice) &&
      orderable.services.isEmpty;

  double? get minPrice => services.isEmpty
      ? null
      : services.map((service) => service.price).reduce(min);
}
