import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:flutter/widgets.dart';

class AdminItemsHeader extends StatelessWidget {
  const AdminItemsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(AppStrings.items, style: AppTextStyles.title),
        const SizedBox(width: AppDimens.s12),
        Expanded(
          child: Text(
            AdminOrderStrings.itemsNote,
            textAlign: TextAlign.end,
            style: AppTextStyles.caption,
          ),
        ),
      ],
    );
  }
}
