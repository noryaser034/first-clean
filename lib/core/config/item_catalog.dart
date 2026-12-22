abstract final class ItemCatalog {
  static const _directory = 'assets/icons/items';
  static const _fallback = 'shirt';

  static const _icons = {
    'قميص': 'shirt',
    'تيشيرت': 'tshirt',
    'بلوزة': 'blouse',
    'جيبة': 'skirt',
    'فستان': 'dress',
    'فستان سواريه': 'gown',
    'بنطلون': 'pants',
    'جينز': 'jeans',
    'جاكت': 'jacket',
    'بالطو': 'coat',
    'بدلة كاملة': 'suit',
    'عباية': 'abaya',
    'جلابية': 'galabeya',
    'بيجامة': 'pajama',
    'كرافتة': 'tie',
    'ستارة': 'curtain',
    'ملاية سرير': 'bedsheet',
    'لحاف': 'duvet',
    'بطانية صغيرة': 'blanket_small',
    'بطانية كبيرة': 'blanket_large',
    'مفرش سفرة': 'tablecloth',
    'فوطة': 'towel',
    'سجاد': 'carpet',
  };

  static const names = [
    'قميص',
    'تيشيرت',
    'بلوزة',
    'جيبة',
    'فستان',
    'فستان سواريه',
    'بنطلون',
    'جينز',
    'جاكت',
    'بالطو',
    'بدلة كاملة',
    'عباية',
    'جلابية',
    'بيجامة',
    'كرافتة',
    'ستارة',
    'ملاية سرير',
    'لحاف',
    'بطانية صغيرة',
    'بطانية كبيرة',
    'مفرش سفرة',
    'فوطة',
    'سجاد',
  ];

  static String icon(String name) =>
      '$_directory/${_icons[name.trim()] ?? _fallback}.svg';
}
