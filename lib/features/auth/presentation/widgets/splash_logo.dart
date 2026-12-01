import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:first_clean/features/auth/presentation/widgets/hanger_painter.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_bubbles.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_logo_tile.dart';
import 'package:flutter/widgets.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({required this.motion, super.key});

  static final _scale = Tween<double>(
    begin: SplashMotion.logoScaleStart,
    end: 1,
  );

  final SplashMotion motion;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: motion.logoFade,
      child: ScaleTransition(
        scale: motion.logoScale.drive(_scale),
        child: SplashLogoTile(
          child: CustomPaint(
            painter: HangerPainter(motion.hanger),
            child: SplashBubbles(motion: motion),
          ),
        ),
      ),
    );
  }
}
