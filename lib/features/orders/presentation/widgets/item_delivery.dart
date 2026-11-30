import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';

class ItemDelivery extends StatelessWidget {
  const ItemDelivery({required this.date, super.key});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: OrderDimens.deliveryStart,
      ),
      child: Row(
        children: [
          const SvgIcon(AppAssets.calendar, color: AppColors.textMuted),
          const SizedBox(width: OrderDimens.deliveryGap),
          Expanded(
            child: Text(
              OrderStrings.expectedDelivery(
                DateFormatter.weekdayDayMonth(date),
              ),
              style: AppTextStyles.caption,
            ),
          ),
        ],
      ),
    );
  }
}
