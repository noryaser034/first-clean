import 'package:flutter/painting.dart';

class LabelStyle {
  const LabelStyle({
    required this.label,
    required this.foreground,
    required this.background,
  });

  final String label;
  final Color foreground;
  final Color background;

  LabelStyle withLabel(String label) =>
      LabelStyle(label: label, foreground: foreground, background: background);
}
