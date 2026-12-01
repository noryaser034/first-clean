import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:flutter/widgets.dart';

class CustomerAvatar extends StatelessWidget {
  const CustomerAvatar({required this.name, super.key});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AdminOrderDimens.customerAvatar,
      height: AdminOrderDimens.customerAvatar,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.primaryLight,
        shape: BoxShape.circle,
      ),
      child: Text(
        name.trim().characters.take(1).string,
        textScaler: TextScaler.noScaling,
        style: AppTextStyles.h3.copyWith(color: AppColors.primary),
      ),
    );
  }
}
