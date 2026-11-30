import 'dart:math';

import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/bottom_nav_entry.dart';
import 'package:first_clean/core/widgets/bottom_nav_item.dart';
import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    required this.entries,
    required this.currentIndex,
    required this.onSelected,
    required this.labelSize,
    super.key,
  });

  final List<BottomNavEntry> entries;
  final int currentIndex;
  final ValueChanged<int> onSelected;
  final BottomNavLabelSize labelSize;

  double _height(BuildContext context) => max(
    AppDimens.bottomNavHeight,
    AppDimens.bottomNavContent + MediaQuery.paddingOf(context).bottom,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _height(context),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (index, entry) in entries.indexed)
            Expanded(
              child: BottomNavItem(
                entry: entry,
                isSelected: index == currentIndex,
                labelSize: labelSize,
                onTap: () => onSelected(index),
              ),
            ),
        ],
      ),
    );
  }
}
