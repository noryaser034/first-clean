abstract final class AppAssets {
  static const logo = 'assets/icons/logo.svg';
  static const phone = 'assets/icons/phone.svg';
  static const lock = 'assets/icons/lock.svg';
  static const eye = 'assets/icons/eye.svg';
  static const eyeOff = 'assets/icons/eye_off.svg';
  static const cart = 'assets/icons/cart.svg';
  static const search = 'assets/icons/search.svg';
  static const clock = 'assets/icons/clock.svg';
  static const orders = 'assets/icons/orders.svg';
  static const edit = 'assets/icons/edit.svg';
  static const mail = 'assets/icons/mail.svg';
  static const delete = 'assets/icons/delete.svg';
  static const ticket = 'assets/icons/ticket.svg';
  static const calendar = 'assets/icons/calendar.svg';
  static const location = 'assets/icons/location.svg';
  static const check = 'assets/icons/check.svg';
  static const home = 'assets/icons/home.svg';
  static const user = 'assets/icons/user.svg';
  static const users = 'assets/icons/users.svg';
  static const store = 'assets/icons/store.svg';
  static const language = 'assets/icons/language.svg';
  static const logout = 'assets/icons/logout.svg';
  static const back = 'assets/icons/back.svg';
  static const chevronEnd = 'assets/icons/chevron_end.svg';
  static const chevronDown = 'assets/icons/chevron_down.svg';
  static const plus = 'assets/icons/plus.svg';
  static const minus = 'assets/icons/minus.svg';
  static const close = 'assets/icons/close.svg';
  static const error = 'assets/icons/error.svg';
  static const shirt = 'assets/icons/shirt.svg';
  static const logoWhite = 'assets/icons/logo_white.svg';

  static const _garments = {
    'قميص': shirt,
    'فستان': 'assets/icons/dress.svg',
    'بنطلون': 'assets/icons/pants.svg',
    'بدلة': 'assets/icons/suit.svg',
    'بطانية': 'assets/icons/blanket.svg',
    'ستارة': 'assets/icons/curtain.svg',
  };

  static String garment(String itemName) => _garments[itemName.trim()] ?? shirt;
}
