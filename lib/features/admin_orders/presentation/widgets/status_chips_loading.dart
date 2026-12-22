import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';

class StatusChipsLoading extends StatelessWidget {
  const StatusChipsLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: AppDimens.chipHeight,
      child: Center(
        child: SizedBox.square(
          dimension: AppDimens.iconMedium,
          child: CircularProgressIndicator(
            strokeWidth: AppDimens.loaderStroke,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
