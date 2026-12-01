import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/add_service_button.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/expanded_item_head.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/service_row.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/material.dart';

class ExpandedItemCard extends StatelessWidget {
  const ExpandedItemCard({required this.item, super.key});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AdminItemDimens.expandedGap),
      child: AppCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            ExpandedItemHead(item: item),
            const Divider(
              height: 0,
              indent: AppDimens.cardPadding,
              endIndent: AppDimens.cardPadding,
            ),
            const SizedBox(height: AdminItemDimens.serviceTop),
            for (final service in item.services)
              ServiceRow(item: item, service: service),
            AddServiceButton(item: item),
          ],
        ),
      ),
    );
  }
}
