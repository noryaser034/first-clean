import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_logo.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_tagline.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_title.dart';
import 'package:flutter/widgets.dart';

class SplashBrand extends StatelessWidget {
  const SplashBrand({required this.motion, super.key});

  final SplashMotion motion;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SplashLogo(motion: motion),
        const SizedBox(height: AppDimens.s12),
        SplashTitle(animation: motion.title),
        const SizedBox(height: AppDimens.s2),
        SplashTagline(animation: motion.tagline),
      ],
    );
  }
}
