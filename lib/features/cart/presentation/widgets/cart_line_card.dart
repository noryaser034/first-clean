import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/title_subtitle.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cart_dimens.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/widgets/cart_line_icon.dart';
import 'package:flutter/widgets.dart';

class CartLineCard extends StatelessWidget {
  const CartLineCard({
    required this.line,
    required this.onLongPress,
    super.key,
  });

  final CartLine line;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onLongPress: onLongPress,
      padding: const EdgeInsetsDirectional.only(
        start: AppDimens.s14,
        end: AppDimens.cardPadding,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: CartDimens.lineHeight),
        child: Row(
          children: [
            CartLineIcon(itemName: line.itemName),
            const SizedBox(width: AppDimens.s12),
            Expanded(
              child: TitleSubtitle(
                title: line.itemName,
                subtitle: CartStrings.lineDetails(
                  line.serviceName,
                  line.quantity,
                  line.isDynamicPrice
                      ? AppStrings.pricedLater
                      : MoneyFormatter.format(line.price),
                ),
                titleStyle: AppTextStyles.bodyStrong,
                spacing: AppDimens.s2,
              ),
            ),
            const SizedBox(width: AppDimens.s8),
            Text(
              line.isDynamicPrice
                  ? AppStrings.pricedLater
                  : MoneyFormatter.format(line.total),
              style: AppTextStyles.bodyStrong,
            ),
          ],
        ),
      ),
    );
  }
}
