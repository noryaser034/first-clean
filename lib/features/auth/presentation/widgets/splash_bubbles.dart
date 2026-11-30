import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/logo_geometry.dart';
import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:first_clean/features/auth/presentation/splash_waves.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_bubble.dart';
import 'package:flutter/widgets.dart';

class SplashBubbles extends StatelessWidget {
  const SplashBubbles({required this.motion, super.key});

  final SplashMotion motion;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: motion.loop,
      builder: (_, child) => Transform.translate(
        offset: Offset(
          0,
          -AuthDimens.splashFloat * SplashWaves.float(motion.loop.value),
        ),
        child: child,
      ),
      child: Stack(
        children: [
          for (final (index, bubble) in LogoGeometry.bubbles.indexed)
            SplashBubble(bubble: bubble, scale: motion.bubble(index)),
        ],
      ),
    );
  }
}
