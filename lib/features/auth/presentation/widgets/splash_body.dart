import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_brand.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_circles.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_dots.dart';
import 'package:flutter/widgets.dart';

class SplashBody extends StatelessWidget {
  const SplashBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      fit: StackFit.expand,
      children: [
        SplashCircles(),
        Padding(
          padding: EdgeInsets.only(bottom: AuthDimens.splashLift),
          child: SplashBrand(),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: AuthDimens.splashDotsBottom,
          child: SplashDots(),
        ),
      ],
    );
  }
}
