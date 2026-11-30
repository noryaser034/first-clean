import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/logo_geometry.dart';
import 'package:flutter/widgets.dart';

class SplashBubble extends StatelessWidget {
  const SplashBubble({required this.bubble, required this.scale, super.key});

  static const _unit = AuthDimens.splashLogo / LogoGeometry.viewBox;

  final LogoBubble bubble;
  final Animation<double> scale;

  @override
  Widget build(BuildContext context) {
    final outerRadius = bubble.radius + bubble.stroke / 2;
    return Positioned.fromRect(
      rect: Rect.fromCircle(
        center: bubble.center * _unit,
        radius: outerRadius * _unit,
      ),
      child: ScaleTransition(
        scale: scale,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.primary,
              width: bubble.stroke * _unit,
            ),
          ),
        ),
      ),
    );
  }
}
