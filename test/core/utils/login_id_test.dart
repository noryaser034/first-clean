import 'package:first_clean/core/config/validation_strings.dart';
import 'package:first_clean/core/utils/login_id.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('letters or @ mean an email sent as it is', () {
    for (final input in ['Admin@Mail.com', 'admin', '123@', 'نور']) {
      expect(LoginId.isEmail(input), isTrue, reason: input);
      expect(LoginId.normalize(' $input '), input);
      expect(Validators.email(input), isNull);
    }
  });

  test('digits mean a phone', () {
    expect(LoginId.normalize('+20 101 234 5678'), '01012345678');
    expect(LoginId.normalize('٠١٠١٢٣٤٥٦٧٨'), '01012345678');
    expect(Validators.email('010'), ValidationStrings.invalidEmail);
    expect(Validators.email(' '), ValidationStrings.requiredEmail);
  });
}
