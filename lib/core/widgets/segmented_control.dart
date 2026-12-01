import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/widgets/segment.dart';
import 'package:flutter/widgets.dart';

class SegmentedControl extends StatelessWidget {
  const SegmentedControl({
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    this.isDense = false,
    super.key,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool isDense;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: isDense
          ? AppDimens.segmentedHeightDense
          : AppDimens.segmentedHeight,
      padding: const EdgeInsets.all(AppDimens.s4),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: isDense ? AppRadius.field : AppRadius.segmentTrack,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, label) in labels.indexed)
            Expanded(
              child: Segment(
                label: label,
                isSelected: index == selectedIndex,
                isDense: isDense,
                onTap: () => onSelected(index),
              ),
            ),
        ],
      ),
    );
  }
}
