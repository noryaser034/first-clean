import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_selection_state.freezed.dart';

@freezed
abstract class ItemSelectionState with _$ItemSelectionState {
  const ItemSelectionState._();

  const factory ItemSelectionState({
    required Item item,
    required ItemService service,
    @Default(1) int quantity,
  }) = _ItemSelectionState;

  CartLine get cartLine => CartLine(
    itemServiceID: service.itemServiceID,
    itemName: item.itemName,
    serviceName: service.serviceName,
    price: service.price,
    durationDays: service.durationDays,
    quantity: quantity,
    isDynamicPrice: service.isDynamicPrice,
  );
}
