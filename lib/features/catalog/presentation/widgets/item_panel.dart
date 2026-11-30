import 'dart:math';

import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:first_clean/features/catalog/presentation/widgets/add_to_cart_button.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_panel_summary.dart';
import 'package:flutter/widgets.dart';

class ItemPanel extends StatelessWidget {
  const ItemPanel({required this.line, super.key});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.viewPaddingOf(context).bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimens.screenPadding,
        AppDimens.s16,
        AppDimens.screenPadding,
        max(CatalogDimens.panelBottom, inset),
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        children: [
          ItemPanelSummary(line: line),
          const SizedBox(height: AppDimens.s10),
          AddToCartButton(line: line),
        ],
      ),
    );
  }
}
