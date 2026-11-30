abstract final class MoneyFormatter {
  static const _currency = 'ج';
  static final _thousands = RegExp(r'(?<=\d)(?=(\d{3})+$)');

  static String format(num amount) {
    final parts = amount.abs().toStringAsFixed(2).split('.');
    final whole = parts.first.replaceAll(_thousands, ',');
    final number = parts.last == '00' ? whole : '$whole.${parts.last}';
    final sign = amount < 0 ? '− ' : '';
    return '$sign$number $_currency';
  }

  static String discount(num amount) =>
      amount == 0 ? format(0) : format(-amount.abs());
}
