import 'package:first_clean/core/config/validation_strings.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('email and phone formats', () {
    expect(Validators.email(' a@b.co '), isNull);
    expect(Validators.email('a@b'), ValidationStrings.invalidEmail);
    expect(Validators.phone('01512345678'), isNull);
    expect(Validators.phone('0151234567'), ValidationStrings.invalidPhone);
    expect(Validators.phone('01312345678'), ValidationStrings.invalidPhone);
  });

  test('passwords', () {
    expect(Validators.newPassword('1234567'), ValidationStrings.shortPassword);
    expect(Validators.newPassword('12345678'), isNull);
    expect(
      Validators.confirmation('a', 'b'),
      ValidationStrings.passwordMismatch,
    );
    expect(Validators.confirmation('a', 'a'), isNull);
  });
}
