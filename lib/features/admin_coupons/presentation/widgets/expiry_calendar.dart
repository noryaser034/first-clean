import 'package:first_clean/features/admin_coupons/presentation/coupon_dimens.dart';
import 'package:flutter/material.dart';

class ExpiryCalendar extends StatelessWidget {
  const ExpiryCalendar({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final DateTime? selected;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());
    final date = selected;
    return CalendarDatePicker(
      initialDate: date == null || date.isBefore(today) ? today : date,
      firstDate: today,
      lastDate: DateTime(
        today.year + CouponDimens.calendarYears,
        DateTime.december,
        31,
      ),
      onDateChanged: onSelected,
    );
  }
}
