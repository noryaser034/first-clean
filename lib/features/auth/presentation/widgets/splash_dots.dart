import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/circle_shape.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:flutter/widgets.dart';

class SplashDots extends StatelessWidget {
  const SplashDots({super.key});

  static const _opacities = [0.3, 0.6, 1.0];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppDimens.s8,
      children: [
        for (final opacity in _opacities)
          CircleShape(
            diameter: AuthDimens.splashDot,
            color: AppColors.surface.withValues(alpha: opacity),
          ),
      ],
    );
  }
}
