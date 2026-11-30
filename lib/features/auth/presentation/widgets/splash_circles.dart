import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_circle.dart';
import 'package:flutter/widgets.dart';

class SplashCircles extends StatelessWidget {
  const SplashCircles({required this.motion, super.key});

  final SplashMotion motion;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: AuthDimens.topCircleTop,
          right: AuthDimens.topCircleRight,
          child: _circle(0, AuthDimens.topCircle),
        ),
        Positioned(
          bottom: AuthDimens.bottomCircleBottom,
          left: AuthDimens.bottomCircleLeft,
          child: _circle(1, AuthDimens.bottomCircle, AppColors.primaryDark),
        ),
        Positioned(
          bottom: AuthDimens.bubbleBottom,
          right: AuthDimens.bubbleRight,
          child: _circle(2, AuthDimens.bubble),
        ),
        Positioned(
          top: AuthDimens.dropTop,
          left: AuthDimens.dropLeft,
          child: _circle(3, AuthDimens.drop),
        ),
      ],
    );
  }

  Widget _circle(
    int index,
    double diameter, [
    Color color = AppColors.primaryAccent,
  ]) => SplashCircle(
    animation: motion.circle(index),
    diameter: diameter,
    color: color,
  );
}
