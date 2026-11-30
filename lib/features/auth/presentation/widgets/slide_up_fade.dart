import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:flutter/widgets.dart';

class SlideUpFade extends StatelessWidget {
  const SlideUpFade({required this.animation, required this.child, super.key});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: AnimatedBuilder(
        animation: animation,
        builder: (_, child) => Transform.translate(
          offset: Offset(0, AuthDimens.splashSlide * (1 - animation.value)),
          child: child,
        ),
        child: child,
      ),
    );
  }
}
