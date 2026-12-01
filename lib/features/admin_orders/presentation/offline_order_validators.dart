import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';

abstract final class OfflineOrderValidators {
  static String? fullName(String? value) =>
      Validators.filled(value, OfflineOrderStrings.requiredName);

  static String? phone(String? value) =>
      value == null || value.trim().isEmpty ? null : Validators.phone(value);
}
