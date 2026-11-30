import 'package:flutter/widgets.dart';

class CircleShape extends StatelessWidget {
  const CircleShape({required this.diameter, required this.color, super.key});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: diameter,
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
