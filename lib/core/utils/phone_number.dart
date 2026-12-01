import 'package:first_clean/core/utils/arabic_text.dart';

abstract final class PhoneNumber {
  static const countryCode = '+20';

  static const _countryDigits = '20';
  static final _separators = RegExp(r'[\s\-+()]');
  static final _national = RegExp(r'^1[0125]\d{8}$');

  static String? toLocal(String input) {
    final digits = ArabicText.westernDigits(input).replaceAll(_separators, '');
    final national = _withoutPrefix(digits);
    return _national.hasMatch(national) ? '0$national' : null;
  }

  static String _withoutPrefix(String digits) {
    final isInternational = digits.startsWith(_countryDigits);
    final local = isInternational
        ? digits.substring(_countryDigits.length)
        : digits;
    return local.startsWith('0') ? local.substring(1) : local;
  }
}
