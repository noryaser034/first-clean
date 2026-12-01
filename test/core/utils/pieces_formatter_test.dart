import 'package:first_clean/core/utils/pieces_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('pieces follow the Arabic plural', () {
    for (final (pieces, text) in [
      (0, '0 قطع'),
      (1, 'قطعة واحدة'),
      (2, 'قطعتين'),
      (3, '3 قطع'),
      (10, '10 قطع'),
      (11, '11 قطعة'),
    ]) {
      expect(PiecesFormatter.format(pieces), text);
    }
  });
}
