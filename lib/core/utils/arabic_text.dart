abstract final class ArabicText {
  static const _arabicZero = 0x0660;
  static const _westernZero = 0x30;
  static final _diacritics = RegExp('[ً-ْـ]');
  static final _alef = RegExp('[أإآ]');
  static final _arabicDigit = RegExp('[٠-٩]');

  static String normalize(String text) => text
      .trim()
      .toLowerCase()
      .replaceAll(_diacritics, '')
      .replaceAll(_alef, 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي');

  static String westernDigits(String text) =>
      text.replaceAllMapped(_arabicDigit, _westernDigit);

  static String _westernDigit(Match match) =>
      String.fromCharCode(match[0]!.codeUnitAt(0) - _arabicZero + _westernZero);
}
