import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:first_clean/features/catalog/presentation/catalog_dimens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCountBadge extends StatelessWidget {
  const CartCountBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final pieces = context.select<CartCubit, int>((cart) => cart.state.pieces);
    if (pieces == 0) return const SizedBox.shrink();
    return IgnorePointer(
      child: Container(
        height: CatalogDimens.badge,
        constraints: const BoxConstraints(minWidth: CatalogDimens.badge),
        padding: const EdgeInsets.symmetric(
          horizontal: CatalogDimens.badgePadding,
        ),
        decoration: const BoxDecoration(
          color: AppColors.danger,
          borderRadius: AppRadius.countBadge,
        ),
        child: Center(
          widthFactor: 1,
          child: Text(
            '$pieces',
            textScaler: TextScaler.noScaling,
            style: AppTextStyles.tinyStrong.copyWith(color: AppColors.surface),
          ),
        ),
      ),
    );
  }
}
