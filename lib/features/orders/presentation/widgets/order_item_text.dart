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

  String get _subtitle {
    final subTotal = MoneyFormatter.format(item.subTotal);
    if (item.isAwaitingPrice) return OrderStrings.awaitingPrice;
    if (item.hasLumpPrice) {
      return OrderStrings.lumpPrice(item.quantity, subTotal);
    }
    return OrderStrings.itemPrice(
      item.quantity,
      MoneyFormatter.format(item.unitPrice),
      subTotal,
    );
  }

  @override
  Widget build(BuildContext context) {
    return TitleSubtitle(
      title: OrderStrings.itemTitle(item.itemName, item.serviceName),
      subtitle: _subtitle,
      titleStyle: AppTextStyles.bodyStrong,
      spacing: AppDimens.s2,
    );
  }
}
