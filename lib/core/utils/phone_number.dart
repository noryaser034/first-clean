abstract final class PhoneNumber {
  static const countryCode = '+20';

  static const _countryDigits = '20';
  static const _arabicZero = 0x0660;
  static const _westernZero = 0x30;
  static final _arabicDigit = RegExp('[٠-٩]');
  static final _separators = RegExp(r'[\s\-+()]');
  static final _national = RegExp(r'^1[0125]\d{8}$');

  static String? toLocal(String input) {
    final digits = input
        .replaceAllMapped(_arabicDigit, _westernDigit)
        .replaceAll(_separators, '');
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

  static String _westernDigit(Match match) =>
      String.fromCharCode(match[0]!.codeUnitAt(0) - _arabicZero + _westernZero);
}
