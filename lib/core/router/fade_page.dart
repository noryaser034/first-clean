import 'package:first_clean/core/theme/app_durations.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class FadePage extends CustomTransitionPage<void> {
  FadePage({required GoRouterState state, required super.child})
    : super(
        key: state.pageKey,
        transitionDuration: AppDurations.pageFade,
        reverseTransitionDuration: AppDurations.pageFade,
        transitionsBuilder: _fade,
      );

  static Widget _fade(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => FadeTransition(opacity: animation, child: child);
}
