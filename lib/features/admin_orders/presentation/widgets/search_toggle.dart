import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchToggle extends StatelessWidget {
  const SearchToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<OrdersFilterCubit>();
    final isSearching = filter.state.isSearching;
    return Tooltip(
      message: isSearching
          ? AdminOrderStrings.closeSearch
          : AdminOrderStrings.search,
      child: Material(
        color: AppColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.iconTile,
          side: BorderSide(color: AppColors.border),
        ),
        child: InkWell(
          onTap: filter.toggleSearch,
          child: SizedBox.square(
            dimension: AdminOrderDimens.searchButton,
            child: Center(
              child: isSearching
                  ? const Icon(Icons.close_rounded, color: AppColors.text)
                  : const SvgIcon(AppAssets.search, color: AppColors.text),
            ),
          ),
        ),
      ),
    );
  }
}
