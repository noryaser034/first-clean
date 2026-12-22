import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/core/utils/days_formatter.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/utils/status_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('money drops empty decimals and groups thousands', () {
    expect(MoneyFormatter.format(65), '65 ج');
    expect(MoneyFormatter.format(58.5), '58.50 ج');
    expect(MoneyFormatter.format(1240), '1,240 ج');
    expect(MoneyFormatter.format(1234567.25), '1,234,567.25 ج');
    expect(MoneyFormatter.discount(6.5), '− 6.50 ج');
    expect(MoneyFormatter.discount(0), '0 ج');
  });

  test('days follow the Arabic forms', () {
    expect(DaysFormatter.format(1), 'يوم واحد');
    expect(DaysFormatter.format(2), 'يومين');
    expect(DaysFormatter.format(4), '4 أيام');
  });

  test('dates use Arabic weekdays and months', () {
    expect(
      DateFormatter.weekdayDayMonth(DateTime(2026, 11, 30)),
      'الاثنين 30 نوفمبر',
    );
    expect(
      DateFormatter.weekdayDayMonth(DateTime(2026, 11, 29)),
      'الأحد 29 نوفمبر',
    );
    expect(
      DateFormatter.dayMonthYear(DateTime(2026, 12, 31)),
      '31 ديسمبر 2026',
    );
  });

  test('statuses map by English and Arabic names', () {
    expect(StatusMapper.style('قيد الغسيل').foreground, AppColors.info);
    expect(StatusMapper.style('تم الكي').foreground, AppColors.purple);
    expect(StatusMapper.style('تم التسليم').background, AppColors.successLight);
    final pickup = StatusMapper.style('جاري الاستلام');
    expect(pickup.label, 'جاري الاستلام');
    expect(pickup.foreground, AppColors.textMuted);
    expect(StatusMapper.style('جاري الإستلام').label, 'جاري الإستلام');
    expect(StatusMapper.style('Lost').label, 'Lost');
    expect(StatusMapper.style('Lost').foreground, AppColors.textMuted);
  });
}
