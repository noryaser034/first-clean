import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:first_clean/features/catalog/presentation/widgets/panel_duration.dart';
import 'package:first_clean/features/catalog/presentation/widgets/panel_total.dart';
import 'package:flutter/widgets.dart';

class ItemPanelSummary extends StatelessWidget {
  const ItemPanelSummary({required this.line, super.key});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          flex: CatalogDimens.panelTotalFlex,
          child: PanelTotal(total: line.total, isDynamic: line.isDynamicPrice),
        ),
        Expanded(
          flex: CatalogDimens.panelDurationFlex,
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.s8),
            child: PanelDuration(days: line.durationDays),
          ),
        ),
      ],
    );
  }
}
