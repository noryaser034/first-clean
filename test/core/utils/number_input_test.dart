import 'package:first_clean/core/utils/number_input.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads western and arabic numbers', () {
    expect(NumberInput.toDecimal(' 12.5 '), 12.5);
    expect(NumberInput.toDecimal('١٢٫٥'), 12.5);
    expect(NumberInput.toDecimal('12,5'), 12.5);
    expect(NumberInput.toInteger('٢٠'), 20);
    for (final text in ['', 'abc', 'NaN', 'Infinity', '1.2.3']) {
      expect(NumberInput.toDecimal(text), isNull, reason: text);
    }
    expect(NumberInput.toInteger('1.5'), isNull);
  });
}
