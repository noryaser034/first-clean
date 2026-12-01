import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/widgets/bottom_nav_bar.dart';
import 'package:first_clean/core/widgets/bottom_nav_entry.dart';
import 'package:first_clean/core/widgets/bottom_nav_item.dart';
import 'package:flutter/material.dart';

class AdminBottomNav extends StatelessWidget {
  const AdminBottomNav({
    required this.currentIndex,
    required this.onSelected,
    super.key,
  });

  static const _entries = [
    BottomNavEntry(icon: AppAssets.orders, label: AppStrings.orders),
    BottomNavEntry(icon: AppAssets.store, label: AppStrings.items),
    BottomNavEntry(icon: AppAssets.ticket, label: AppStrings.coupons),
    BottomNavEntry(icon: AppAssets.users, label: AppStrings.users),
    BottomNavEntry(icon: AppAssets.user, label: AppStrings.profile),
  ];

  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => BottomNavBar(
    entries: _entries,
    currentIndex: currentIndex,
    onSelected: onSelected,
    labelSize: BottomNavLabelSize.small,
  );
}
