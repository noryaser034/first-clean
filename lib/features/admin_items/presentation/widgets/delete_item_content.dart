import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_action_error.dart';
import 'package:flutter/widgets.dart';

class DeleteItemContent extends StatelessWidget {
  const DeleteItemContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AdminItemStrings.deleteNote,
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
        ),
        const ItemActionError(),
      ],
    );
  }
}
