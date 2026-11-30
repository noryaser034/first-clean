import 'dart:ui';

typedef LogoBubble = ({Offset center, double radius, double stroke});

abstract final class LogoGeometry {
  static const viewBox = 96.0;
  static const tileRadius = 28.0;
  static const hangerStroke = 4.5;

  static const bubbles = <LogoBubble>[
    (center: Offset(70, 26), radius: 6, stroke: 3),
    (center: Offset(78, 38), radius: 3.5, stroke: 2.5),
    (center: Offset(24, 30), radius: 4, stroke: 2.5),
  ];

  static final hanger = Path()
    ..moveTo(48, 30)
    ..cubicTo(48, 24, 56, 24, 56, 30)
    ..cubicTo(56, 35, 48, 36, 48, 41)
    ..lineTo(22, 60)
    ..cubicTo(19, 62, 20, 66, 24, 66)
    ..lineTo(72, 66)
    ..cubicTo(76, 66, 77, 62, 74, 60)
    ..lineTo(48, 41);
}
