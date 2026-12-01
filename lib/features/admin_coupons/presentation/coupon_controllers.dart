import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/core/utils/number_input.dart';
import 'package:flutter/widgets.dart';

class CouponControllers {
  final code = TextEditingController();
  final value = TextEditingController();
  final maxUses = TextEditingController();
  final expiry = TextEditingController();

  String get trimmedCode => code.text.trim();

  double get discount => NumberInput.toDecimal(value.text)!;

  int? get uses => NumberInput.toInteger(maxUses.text);

  void showExpiry(DateTime? date) =>
      expiry.text = date == null ? '' : DateFormatter.dayMonthYear(date);

  void dispose() {
    code.dispose();
    value.dispose();
    maxUses.dispose();
    expiry.dispose();
  }
}
