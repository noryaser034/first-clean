import 'package:flutter/animation.dart';

class SplashMotion {
  const SplashMotion({required this.intro, required this.loop});

  static const introMs = 1950;
  static const loopMs = 2400;
  static const introDuration = Duration(milliseconds: introMs);
  static const loopDuration = Duration(milliseconds: loopMs);
  static const floatStart = 1450 / introMs;

  static const circleScaleStart = 0.6;
  static const logoScaleStart = 0.5;
  static const dotOpacities = [1.0, 0.6, 0.3];

  static const _circleDelaysMs = [0, 120, 240, 300];
  static const _circleMs = 400;
  static const _bubbleStartMs = 1100;
  static const _bubbleDelayMs = 100;
  static const _bubbleMs = 150;

  final AnimationController intro;
  final AnimationController loop;

  Animation<double> circle(int index) {
    final start = _circleDelaysMs[index];
    return _span(start, start + _circleMs, Curves.easeOutCubic);
  }

  Animation<double> get logoFade => _span(200, 900, Curves.easeOut);

  Animation<double> get logoScale => _span(200, 900, Curves.easeOutBack);

  Animation<double> get hanger => _span(600, 1300, Curves.easeOut);

  Animation<double> bubble(int index) {
    final start = _bubbleStartMs + index * _bubbleDelayMs;
    return _span(start, start + _bubbleMs, Curves.easeOut);
  }

  Animation<double> get title => _span(1300, 1800, Curves.easeOut);

  Animation<double> get tagline => _span(1450, 1950, Curves.easeOut);

  Animation<double> get dots => _span(1800, 1950, Curves.easeOut);

  Animation<double> _span(int startMs, int endMs, Curve curve) => intro.drive(
    CurveTween(
      curve: Interval(startMs / introMs, endMs / introMs, curve: curve),
    ),
  );
}
