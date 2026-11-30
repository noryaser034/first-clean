import 'package:first_clean/core/utils/phone_number.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every way of typing a number gives the local form', () {
    for (final input in [
      '1012345678',
      '01012345678',
      '+201012345678',
      '+20 010 1234 5678',
      '٠١٠١٢٣٤٥٦٧٨',
    ]) {
      expect(PhoneNumber.toLocal(input), '01012345678', reason: input);
    }
  });

  test('invalid numbers are rejected', () {
    for (final input in ['', '0101234567', '01312345678', '010123456789']) {
      expect(PhoneNumber.toLocal(input), isNull, reason: input);
    }
  });
}
