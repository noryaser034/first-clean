import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemActionError extends StatelessWidget {
  const ItemActionError({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ItemActionCubit>().state;
    return switch (state) {
      ItemActionFailed(:final failure) => Padding(
        padding: const EdgeInsets.only(top: AppDimens.s12),
        child: Text(
          failure.message,
          style: AppTextStyles.labelStrong.copyWith(color: AppColors.danger),
        ),
      ),
      _ => const SizedBox.shrink(),
    };
  }
}
