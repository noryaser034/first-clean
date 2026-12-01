import 'package:first_clean/core/utils/arabic_text.dart';

abstract final class NumberInput {
  static final _decimalMark = RegExp('[٫,]');

  static double? toDecimal(String text) {
    final value = double.tryParse(_western(text).replaceAll(_decimalMark, '.'));
    return value != null && value.isFinite ? value : null;
  }

  static int? toInteger(String text) => int.tryParse(_western(text));

  static String _western(String text) => ArabicText.westernDigits(text).trim();
}
