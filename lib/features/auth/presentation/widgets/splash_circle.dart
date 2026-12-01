import 'package:first_clean/core/widgets/circle_shape.dart';
import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:flutter/widgets.dart';

class SplashCircle extends StatelessWidget {
  const SplashCircle({
    required this.animation,
    required this.diameter,
    required this.color,
    super.key,
  });

  static final _scale = Tween<double>(
    begin: SplashMotion.circleScaleStart,
    end: 1,
  );

  final Animation<double> animation;
  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: animation.drive(_scale),
        child: CircleShape(diameter: diameter, color: color),
      ),
    );
  }
}
