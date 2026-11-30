import 'package:flutter/material.dart';

class Pill extends StatelessWidget {
  const Pill({
    required this.label,
    required this.textStyle,
    required this.background,
    required this.height,
    required this.horizontalPadding,
    required this.borderRadius,
    super.key,
  });

  final String label;
  final TextStyle textStyle;
  final Color background;
  final double height;
  final double horizontalPadding;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      decoration: BoxDecoration(color: background, borderRadius: borderRadius),
      child: Center(
        widthFactor: 1,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textStyle,
        ),
      ),
    );
  }
}
