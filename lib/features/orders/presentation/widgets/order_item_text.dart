import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';

class OrderItemText extends StatelessWidget {
  const OrderItemText({required this.item, super.key});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    return TitleSubtitle(
      title: OrderStrings.itemTitle(item.itemName, item.serviceName),
      subtitle: OrderStrings.itemPrice(
        item.quantity,
        MoneyFormatter.format(item.unitPrice),
        MoneyFormatter.format(item.subTotal),
      ),
      titleStyle: AppTextStyles.bodyStrong,
      spacing: AppDimens.s2,
    );
  }
}
