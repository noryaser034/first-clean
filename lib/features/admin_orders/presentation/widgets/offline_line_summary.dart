import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_line_icon.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:flutter/widgets.dart';

class OfflineLineSummary extends StatelessWidget {
  const OfflineLineSummary({required this.line, super.key});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        OfflineLineIcon(itemName: line.itemName),
        const SizedBox(width: AppDimens.s12),
        Expanded(
          child: TitleSubtitle(
            title: line.itemName,
            subtitle: OfflineOrderStrings.line(line.serviceName, line.quantity),
            titleStyle: AppTextStyles.bodySmallStrong,
            spacing: 0,
          ),
        ),
        const SizedBox(width: AppDimens.s8),
        Text(
          MoneyFormatter.format(line.total),
          style: AppTextStyles.bodySmallStrong,
        ),
      ],
    );
  }
}
