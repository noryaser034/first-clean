import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_brand.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_circles.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_dots.dart';
import 'package:flutter/widgets.dart';

class SplashBody extends StatelessWidget {
  const SplashBody({required this.motion, super.key});

  final SplashMotion motion;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        SplashCircles(motion: motion),
        Padding(
          padding: const EdgeInsets.only(bottom: AuthDimens.splashLift),
          child: SplashBrand(motion: motion),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: AuthDimens.splashDotsBottom,
          child: SplashDots(motion: motion),
        ),
      ],
    );
  }
}
