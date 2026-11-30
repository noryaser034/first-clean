import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_logo.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:flutter/widgets.dart';

class SplashBrand extends StatelessWidget {
  const SplashBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const AppLogo.white(size: AuthDimens.splashLogo),
        const SizedBox(height: AppDimens.s12),
        Text(
          AppStrings.appName,
          style: AppTextStyles.display.copyWith(color: AppColors.surface),
        ),
        const SizedBox(height: AppDimens.s2),
        Text(
          AuthStrings.tagline,
          style: AppTextStyles.tagline.copyWith(
            color: AppColors.primaryOnDarkMuted,
          ),
        ),
      ],
    );
  }
}
