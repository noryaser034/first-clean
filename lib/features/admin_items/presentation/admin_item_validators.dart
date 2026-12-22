import 'package:first_clean/core/utils/number_input.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';

abstract final class AdminItemValidators {
  static const _maxDays = 365;

  static String? name(String? value) =>
      Validators.filled(value, AdminItemStrings.requiredName);

  static String? price(String? value) {
    final price = NumberInput.toDecimal(value ?? '');
    return price != null && price > 0 ? null : AdminItemStrings.invalidPrice;
  }

  static String? dynamicPrice(String? value) {
    final price = NumberInput.toDecimal(value ?? '');
    return price != null && price >= 0 ? null : AdminItemStrings.invalidPrice;
  }

  static String? days(String? value) {
    final days = NumberInput.toInteger(value ?? '');
    return days != null && days >= 1 && days <= _maxDays
        ? null
        : AdminItemStrings.invalidDays;
  }
}
