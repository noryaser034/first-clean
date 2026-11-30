import 'package:first_clean/core/utils/phone_number.dart';

abstract final class LoginId {
  static final _emailMark = RegExp(r'[@\p{L}]', unicode: true);

  static bool isEmail(String input) => input.contains(_emailMark);

  static String? normalize(String input) =>
      isEmail(input) ? input.trim() : PhoneNumber.toLocal(input);
}
