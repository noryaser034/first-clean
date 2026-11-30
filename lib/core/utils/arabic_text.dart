abstract final class ArabicText {
  static final _diacritics = RegExp('[ً-ْـ]');
  static final _alef = RegExp('[أإآ]');

  static String normalize(String text) => text
      .trim()
      .toLowerCase()
      .replaceAll(_diacritics, '')
      .replaceAll(_alef, 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي');
}
