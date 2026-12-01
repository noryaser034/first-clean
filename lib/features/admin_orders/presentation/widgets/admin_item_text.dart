import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';

class AdminItemText extends StatelessWidget {
  const AdminItemText({required this.item, super.key});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    final date = item.expectedDeliveryDate;
    return TitleSubtitle(
      title: OrderStrings.itemTitle(item.itemName, item.serviceName),
      subtitle: AdminOrderStrings.itemDetails(
        OrderStrings.itemPrice(
          item.quantity,
          MoneyFormatter.format(item.unitPrice),
          MoneyFormatter.format(item.subTotal),
        ),
        date == null ? null : DateFormatter.dayMonth(date),
      ),
      titleStyle: AppTextStyles.bodyStrong,
      spacing: AppDimens.s2,
    );
  }
}
