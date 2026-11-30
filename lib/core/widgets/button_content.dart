import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';

class ButtonContent extends StatelessWidget {
  const ButtonContent({
    required this.label,
    required this.isLoading,
    required this.color,
    super.key,
  });

  final String label;
  final bool isLoading;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return Text(label);
    return SizedBox.square(
      dimension: AppDimens.loaderSmall,
      child: CircularProgressIndicator(
        strokeWidth: AppDimens.loaderStroke,
        color: color,
        semanticsLabel: label,
      ),
    );
  }
}
