import 'package:first_clean/features/admin_orders/presentation/widgets/assign_tag_button.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/item_tag_badge.dart';
import 'package:flutter/widgets.dart';

class ItemTagRow extends StatelessWidget {
  const ItemTagRow({required this.tagCode, required this.onAssign, super.key});

  final String? tagCode;
  final VoidCallback? onAssign;

  @override
  Widget build(BuildContext context) {
    final code = tagCode;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: code == null
          ? AssignTagButton(onPressed: onAssign)
          : ItemTagBadge(tagCode: code),
    );
  }
}
