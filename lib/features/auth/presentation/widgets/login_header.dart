import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/app_logo.dart';
import 'package:first_clean/core/widgets/circle_shape.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:flutter/widgets.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AuthDimens.loginHeader,
      color: AppColors.primaryLight,
      child: const Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: AuthDimens.headerCircleTop,
            left: AuthDimens.headerCircleLeft,
            child: _HeaderCircle(diameter: AuthDimens.headerCircle),
          ),
          Positioned(
            bottom: AuthDimens.headerBubbleBottom,
            right: AuthDimens.headerBubbleRight,
            child: _HeaderCircle(diameter: AuthDimens.headerBubble),
          ),
          Padding(
            padding: EdgeInsets.only(top: AuthDimens.loginLogoTop),
            child: AppLogo(size: AuthDimens.loginLogo),
          ),
        ],
      ),
    );
  }
}

class _HeaderCircle extends StatelessWidget {
  const _HeaderCircle({required this.diameter});

  final double diameter;

  @override
  Widget build(BuildContext context) =>
      CircleShape(diameter: diameter, color: AppColors.primaryOnDarkMuted);
}
