import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';

class DeliveryNoteBox extends StatelessWidget {
  const DeliveryNoteBox({required this.date, super.key});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: OrderDimens.deliveryNoteHeight,
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.s6),
      decoration: const BoxDecoration(
        color: AppColors.warningLight,
        borderRadius: AppRadius.button,
      ),
      child: Row(
        children: [
          const SvgIcon(AppAssets.calendar),
          const SizedBox(width: AppDimens.s8),
          Expanded(
            child: Text(
              OrderStrings.nearestDelivery(DateFormatter.weekdayDayMonth(date)),
              style: AppTextStyles.bodySmallStrong.copyWith(
                color: AppColors.warning,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
