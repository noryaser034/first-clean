import 'package:first_clean/core/utils/number_input.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_tag_strings.dart';

abstract final class AdminOrderValidators {
  static String? price(String? value) {
    final price = NumberInput.toDecimal(value ?? '');
    return price != null && price > 0 ? null : AdminOrderStrings.invalidPrice;
  }

  static String? tagCode(String? value) {
    final code = value?.trim() ?? '';
    if (code.isEmpty) return AdminTagStrings.tagRequired;
    return code.length > AdminTagStrings.maxLength
        ? AdminTagStrings.tagTooLong
        : null;
  }
}
