import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_dot.dart';
import 'package:flutter/widgets.dart';

class SplashDots extends StatelessWidget {
  const SplashDots({required this.motion, super.key});

  static const _restingOpacities = [1.0, 0.6, 0.3];

  final SplashMotion motion;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: motion.dots,
      child: Row(
        textDirection: TextDirection.ltr,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppDimens.s8,
        children: [
          for (final (index, opacity) in _restingOpacities.indexed)
            SplashDot(loop: motion.loop, index: index, restingOpacity: opacity),
        ],
      ),
    );
  }
}
