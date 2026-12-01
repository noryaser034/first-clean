import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:flutter/widgets.dart';

class AddLineButton extends StatelessWidget {
  const AddLineButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onPressed,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.only(
            top: AppDimens.s8,
            bottom: AppDimens.s6,
          ),
          child: Container(
            width: AdminOrderDimens.addWidth,
            height: AdminOrderDimens.addHeight,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: AppRadius.addLine,
            ),
            child: Text(
              OfflineOrderStrings.add,
              textScaler: TextScaler.noScaling,
              style: AppTextStyles.tinyStrong.copyWith(
                color: AppColors.surface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
