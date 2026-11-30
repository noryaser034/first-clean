import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/features/auth/presentation/logo_geometry.dart';
import 'package:flutter/widgets.dart';

class HangerPainter extends CustomPainter {
  HangerPainter(this.progress) : super(repaint: progress);

  static final _paint = Paint()
    ..color = AppColors.primary
    ..style = PaintingStyle.stroke
    ..strokeWidth = LogoGeometry.hangerStroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  final Animation<double> progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress.value == 0) return;
    canvas.scale(size.width / LogoGeometry.viewBox);
    for (final metric in LogoGeometry.hanger.computeMetrics()) {
      final drawn = metric.extractPath(0, metric.length * progress.value);
      canvas.drawPath(drawn, _paint);
    }
  }

  @override
  bool shouldRepaint(HangerPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
