import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/stat_entry.dart';
import 'package:flutter/material.dart';

class StatCell extends StatelessWidget {
  const StatCell({required this.entry, super.key});

  final StatEntry entry;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            entry.value,
            style: AppTextStyles.stat.copyWith(color: entry.color),
          ),
        ),
        const SizedBox(height: AppDimens.statGap),
        Text(entry.label, maxLines: 1, style: AppTextStyles.caption),
      ],
    );
  }
}
