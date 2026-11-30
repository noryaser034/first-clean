import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/widgets/slide_up_fade.dart';
import 'package:flutter/widgets.dart';

class SplashTagline extends StatelessWidget {
  const SplashTagline({required this.animation, super.key});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return SlideUpFade(
      animation: animation,
      child: Text(
        AuthStrings.tagline,
        style: AppTextStyles.tagline.copyWith(
          color: AppColors.primaryOnDarkMuted,
        ),
      ),
    );
  }
}
