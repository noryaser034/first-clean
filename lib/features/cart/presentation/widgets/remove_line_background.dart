import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:flutter/material.dart';

class RemoveLineBackground extends StatelessWidget {
  const RemoveLineBackground({required this.alignment, super.key});

  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.s20),
      decoration: const BoxDecoration(
        color: AppColors.dangerLight,
        borderRadius: AppRadius.card,
      ),
      child: const Icon(Icons.delete_outline_rounded, color: AppColors.danger),
    );
  }
}
