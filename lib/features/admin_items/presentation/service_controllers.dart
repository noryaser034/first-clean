import 'package:first_clean/core/utils/number_input.dart';
import 'package:first_clean/features/admin_items/domain/entities/new_service.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_validators.dart';
import 'package:first_clean/features/admin_items/domain/entities/service_change.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter/widgets.dart';

class ServiceControllers {
  ServiceControllers(ItemService? service)
    : name = TextEditingController(),
      price = TextEditingController(text: _plain(service?.price)),
      days = TextEditingController(text: service?.durationDays.toString()),
      isDynamicPrice = service?.isDynamicPrice ?? false;

  final TextEditingController name;
  final TextEditingController price;
  final TextEditingController days;
  bool isDynamicPrice;

  NewService newService(int itemID) => NewService(
    itemID: itemID,
    serviceName: name.text.trim(),
    price: NumberInput.toDecimal(price.text)!,
    durationDays: NumberInput.toInteger(days.text)!,
    isDynamicPrice: isDynamicPrice,
  );

  ServiceChange change(ItemService service) => ServiceChange(
    itemServiceID: service.itemServiceID,
    price: NumberInput.toDecimal(price.text)!,
    durationDays: NumberInput.toInteger(days.text)!,
    isDynamicPrice: isDynamicPrice,
  );

  String? validatePrice(String? value) => isDynamicPrice
      ? AdminItemValidators.dynamicPrice(value)
      : AdminItemValidators.price(value);

  void dispose() {
    name.dispose();
    price.dispose();
    days.dispose();
  }

  static String? _plain(double? price) =>
      price?.toStringAsFixed(price == price.roundToDouble() ? 0 : 2);
}
