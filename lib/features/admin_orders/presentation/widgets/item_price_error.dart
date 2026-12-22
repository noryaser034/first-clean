import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_price_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_price_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemPriceError extends StatelessWidget {
  const ItemPriceError({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ItemPriceCubit>().state;
    return switch (state) {
      ItemPriceFailed(:final failure) => Padding(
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
