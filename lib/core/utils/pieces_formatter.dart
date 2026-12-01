abstract final class PiecesFormatter {
  static String format(int pieces) => switch (pieces) {
    1 => 'قطعة واحدة',
    2 => 'قطعتين',
    0 || >= 3 && <= 10 => '$pieces قطع',
    _ => '$pieces قطعة',
  };
}
