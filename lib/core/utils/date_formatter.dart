abstract final class DateFormatter {
  static const _weekdays = [
    'الاثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];

  static const _months = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static String dayMonth(DateTime date) =>
      '${date.day} ${_months[date.month - 1]}';

  static String weekdayDayMonth(DateTime date) =>
      '${_weekdays[date.weekday - 1]} ${dayMonth(date)}';

  static String dayMonthYear(DateTime date) => '${dayMonth(date)} ${date.year}';
}
