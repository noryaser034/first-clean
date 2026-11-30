import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/dot.dart';
import 'package:flutter/material.dart';

class RadioMark extends StatelessWidget {
  const RadioMark({required this.isSelected, super.key});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimens.radioSize,
      height: AppDimens.radioSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.radioOff,
          width: AppDimens.radioBorderWidth,
        ),
      ),
      child: isSelected
          ? const Dot(size: AppDimens.radioDot, color: AppColors.primary)
          : null,
    );
  }
}
