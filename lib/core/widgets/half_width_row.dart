import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';

class HalfWidthRow extends StatelessWidget {
  const HalfWidthRow({required this.start, required this.end, super.key});

  final Widget start;
  final Widget end;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: start),
        const SizedBox(width: AppDimens.s12),
        Expanded(child: end),
      ],
    );
  }
}
