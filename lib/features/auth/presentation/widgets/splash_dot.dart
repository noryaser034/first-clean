import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/circle_shape.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/splash_waves.dart';
import 'package:flutter/widgets.dart';

class SplashDot extends StatelessWidget {
  const SplashDot({
    required this.loop,
    required this.index,
    required this.restingOpacity,
    super.key,
  });

  final AnimationController loop;
  final int index;
  final double restingOpacity;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: loop,
      builder: (_, _) => CircleShape(
        diameter: AuthDimens.splashDot,
        color: AppColors.surface.withValues(alpha: _opacity),
      ),
    );
  }

  double get _opacity => loop.isAnimating
      ? SplashWaves.dotOpacity(loop.value, index)
      : restingOpacity;
}
