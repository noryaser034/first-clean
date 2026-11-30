import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';

class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimens.s24),
        child: SizedBox.square(
          dimension: AppDimens.loader,
          child: CircularProgressIndicator(
            strokeWidth: AppDimens.loaderStroke,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
