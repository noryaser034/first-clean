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

  Item get orderable => copyWith(services: offlineServices);

  List<ItemService> get offlineServices =>
      services.where((service) => service.isOrderable).toList();

  bool get isDynamicOnly =>
      services.isNotEmpty &&
      services.every((service) => service.isDynamicPrice);

  double? get fixedMinPrice {
    final prices = [
      for (final service in services)
        if (!service.isDynamicPrice) service.price,
    ];
    return prices.isEmpty ? null : prices.reduce(min);
  }

  double? get minPrice => services.isEmpty
      ? null
      : services.map((service) => service.price).reduce(min);
}
