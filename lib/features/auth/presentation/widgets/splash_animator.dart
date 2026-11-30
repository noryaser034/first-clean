import 'package:first_clean/features/auth/presentation/splash_motion.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_body.dart';
import 'package:flutter/widgets.dart';

class SplashAnimator extends StatefulWidget {
  const SplashAnimator({required this.onStarted, super.key});

  final ValueChanged<Future<void>> onStarted;

  @override
  State<SplashAnimator> createState() => _SplashAnimatorState();
}

class _SplashAnimatorState extends State<SplashAnimator>
    with TickerProviderStateMixin {
  late final _intro = AnimationController(
    vsync: this,
    duration: SplashMotion.introDuration,
  )..addListener(_startLoop);
  late final _loop = AnimationController(
    vsync: this,
    duration: SplashMotion.loopDuration,
  );
  bool _hasStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasStarted) return;
    _hasStarted = true;
    widget.onStarted(_start());
  }

  Future<void> _start() {
    if (!MediaQuery.disableAnimationsOf(context)) return _intro.forward();
    _intro
      ..removeListener(_startLoop)
      ..value = 1;
    return Future.value();
  }

  void _startLoop() {
    if (_intro.value < SplashMotion.floatStart) return;
    _intro.removeListener(_startLoop);
    _loop.repeat();
  }

  @override
  void dispose() {
    _intro.dispose();
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SplashBody(
    motion: SplashMotion(intro: _intro, loop: _loop),
  );
}
