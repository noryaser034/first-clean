import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NewOfflineButton extends StatelessWidget {
  const NewOfflineButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      clipBehavior: Clip.antiAlias,
      borderRadius: AppRadius.fab,
      child: InkWell(
        onTap: () => context.go(Routes.adminOfflineOrder),
        child: Container(
          height: AdminOrderDimens.fabHeight,
          constraints: const BoxConstraints(
            minWidth: AdminOrderDimens.fabWidth,
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppDimens.s20),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppDimens.s6,
            children: [
              const SvgIcon(AppAssets.plus, color: AppColors.surface),
              Flexible(
                child: Text(
                  AdminOrderStrings.newOffline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyStrong.copyWith(
                    color: AppColors.surface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
