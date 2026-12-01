import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:flutter/material.dart';

class ItemIconButton extends StatelessWidget {
  const ItemIconButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String tooltip;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkResponse(
        onTap: onTap,
        child: SizedBox.square(
          dimension: AdminItemDimens.iconBox,
          child: Center(child: icon),
        ),
      ),
    );
  }
}
