import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/widgets/bottom_nav_bar.dart';
import 'package:first_clean/core/widgets/bottom_nav_entry.dart';
import 'package:first_clean/core/widgets/bottom_nav_item.dart';
import 'package:flutter/material.dart';

class CustomerBottomNav extends StatelessWidget {
  const CustomerBottomNav({
    required this.currentIndex,
    required this.onSelected,
    super.key,
  });

  static const _entries = [
    BottomNavEntry(icon: AppAssets.home, label: AppStrings.home),
    BottomNavEntry(icon: AppAssets.orders, label: AppStrings.myOrders),
    BottomNavEntry(icon: AppAssets.cart, label: AppStrings.cart),
    BottomNavEntry(icon: AppAssets.user, label: AppStrings.profile),
  ];

  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => BottomNavBar(
    entries: _entries,
    currentIndex: currentIndex,
    onSelected: onSelected,
    labelSize: BottomNavLabelSize.regular,
  );
}
