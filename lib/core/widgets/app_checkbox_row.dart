import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_checkbox_mark.dart';
import 'package:flutter/material.dart';

class AppCheckboxRow extends StatelessWidget {
  const AppCheckboxRow({
    required this.label,
    required this.isChecked,
    required this.onChanged,
    super.key,
  });

  final String label;
  final bool isChecked;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        checked: isChecked,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onChanged(!isChecked),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppDimens.touchTarget),
            child: Row(
              children: [
                AppCheckboxMark(isChecked: isChecked),
                const SizedBox(width: AppDimens.s10),
                Expanded(child: Text(label, style: AppTextStyles.bodyMeta)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
