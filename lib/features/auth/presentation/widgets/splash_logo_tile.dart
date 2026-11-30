import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/logo_geometry.dart';
import 'package:flutter/widgets.dart';

class SplashLogoTile extends StatelessWidget {
  const SplashLogoTile({required this.child, super.key});

  static const _radius = BorderRadius.all(
    Radius.circular(
      LogoGeometry.tileRadius * AuthDimens.splashLogo / LogoGeometry.viewBox,
    ),
  );

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: AuthDimens.splashLogo,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: _radius,
        ),
        child: child,
      ),
    );
  }
}
