import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_service.freezed.dart';

@freezed
abstract class ItemService with _$ItemService {
  const ItemService._();

  const factory ItemService({
    required int itemServiceID,
    required String serviceName,
    required double price,
    required int durationDays,
    @Default(false) bool isDynamicPrice,
  }) = _ItemService;

  bool get isOrderable => itemServiceID > 0;

  bool get isForCustomers => isOrderable && !isDynamicPrice;
}
