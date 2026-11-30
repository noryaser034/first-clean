import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/segment.dart';
import 'package:flutter/material.dart';

class SegmentedControl extends StatelessWidget {
  const SegmentedControl({
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimens.segmentedHeight,
      padding: const EdgeInsets.all(AppDimens.s4),
      decoration: const BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: AppRadius.segmentTrack,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, label) in labels.indexed)
            Expanded(
              child: Segment(
                label: label,
                isSelected: index == selectedIndex,
                onTap: () => onSelected(index),
              ),
            ),
        ],
      ),
    );
  }
}
