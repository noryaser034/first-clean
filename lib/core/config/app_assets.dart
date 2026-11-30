abstract final class AppAssets {
  static const logo = 'assets/icons/logo.svg';
  static const phone = 'assets/icons/phone.svg';
  static const logoWhite = 'assets/icons/logo_white.svg';

  static const _shirt = 'assets/icons/shirt.svg';

  static const _garments = {
    'قميص': _shirt,
    'فستان': 'assets/icons/dress.svg',
    'بنطلون': 'assets/icons/pants.svg',
    'بدلة': 'assets/icons/suit.svg',
    'بطانية': 'assets/icons/blanket.svg',
    'ستارة': 'assets/icons/curtain.svg',
  };

  static String garment(String itemName) =>
      _garments[itemName.trim()] ?? _shirt;
}
