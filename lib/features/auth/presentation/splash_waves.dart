import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:flutter/animation.dart';

abstract final class SplashWaves {
  static const _dotPeriodMs = 600;
  static const _dotDelayMs = 150;
  static const _dotStartMs = 350;
  static const _dotPeakMs = 300;
  static const _minOpacity = 0.3;

  static double float(double loop) => _wave(loop);

  static double dotOpacity(double loop, int index) {
    final elapsedMs =
        loop * SplashMotion.loopMs -
        _dotStartMs -
        index * _dotDelayMs +
        _dotPeakMs;
    final wave = _wave(elapsedMs / _dotPeriodMs % 1);
    return _minOpacity + (1 - _minOpacity) * wave;
  }

  static double _wave(double phase) =>
      Curves.easeInOut.transform(1 - (2 * phase - 1).abs());
}
