import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/circle_shape.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:flutter/widgets.dart';

class SplashCircles extends StatelessWidget {
  const SplashCircles({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Positioned(
          top: AuthDimens.topCircleTop,
          right: AuthDimens.topCircleRight,
          child: CircleShape(
            diameter: AuthDimens.topCircle,
            color: AppColors.primaryAccent,
          ),
        ),
        Positioned(
          bottom: AuthDimens.bottomCircleBottom,
          left: AuthDimens.bottomCircleLeft,
          child: CircleShape(
            diameter: AuthDimens.bottomCircle,
            color: AppColors.primaryDark,
          ),
        ),
        Positioned(
          bottom: AuthDimens.bubbleBottom,
          right: AuthDimens.bubbleRight,
          child: CircleShape(
            diameter: AuthDimens.bubble,
            color: AppColors.primaryAccent,
          ),
        ),
        Positioned(
          top: AuthDimens.dropTop,
          left: AuthDimens.dropLeft,
          child: CircleShape(
            diameter: AuthDimens.drop,
            color: AppColors.primaryAccent,
          ),
        ),
      ],
    );
  }
}
