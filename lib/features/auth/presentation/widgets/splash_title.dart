import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/auth/presentation/widgets/slide_up_fade.dart';
import 'package:flutter/widgets.dart';

class SplashTitle extends StatelessWidget {
  const SplashTitle({required this.animation, super.key});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return SlideUpFade(
      animation: animation,
      child: Text(
        AppStrings.appName,
        style: AppTextStyles.display.copyWith(color: AppColors.surface),
      ),
    );
  }
}
