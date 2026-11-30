import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_durations.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/dot.dart';
import 'package:flutter/material.dart';

class AppSwitch extends StatelessWidget {
  const AppSwitch({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;
    return Semantics(
      toggled: value,
      enabled: onChanged != null,
      child: GestureDetector(
        onTap: onChanged == null ? null : () => onChanged(!value),
        child: AnimatedContainer(
          duration: AppDurations.toggle,
          width: AppDimens.switchWidth,
          height: AppDimens.switchHeight,
          padding: const EdgeInsets.all(AppDimens.switchPadding),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          decoration: BoxDecoration(
            color: value ? AppColors.primary : AppColors.radioOff,
            borderRadius: AppRadius.switchTrack,
          ),
          child: const Dot(
            size: AppDimens.switchThumb,
            color: AppColors.surface,
          ),
        ),
      ),
    );
  }
}
