import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_text_link.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/delete_item_content.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteItemDialog extends StatelessWidget {
  const DeleteItemDialog({required this.item, super.key});

  final Item item;

  @override
  Widget build(BuildContext context) {
    final action = context.watch<ItemActionCubit>();
    final isBusy = action.state.isBusy;
    return AlertDialog(
      backgroundColor: AppColors.surface,
      surfaceTintColor: AppColors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.card),
      title: Text(
        AdminItemStrings.deleteQuestion(item.itemName),
        style: AppTextStyles.h3,
      ),
      content: const DeleteItemContent(),
      actions: [
        AppTextLink(
          label: AdminItemStrings.cancel,
          color: AppColors.textMuted,
          onPressed: isBusy ? null : () => Navigator.of(context).pop(),
        ),
        AppTextLink(
          label: AdminItemStrings.delete,
          color: isBusy ? AppColors.radioOff : AppColors.danger,
          onPressed: isBusy ? null : () => action.deleteItem(item.itemID),
        ),
      ],
    );
  }
}
