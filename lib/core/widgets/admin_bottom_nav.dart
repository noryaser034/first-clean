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
    BottomNavEntry(icon: Icons.receipt_long_outlined, label: AppStrings.orders),
    BottomNavEntry(icon: Icons.storefront_outlined, label: AppStrings.items),
    BottomNavEntry(
      icon: Icons.confirmation_number_outlined,
      label: AppStrings.coupons,
    ),
    BottomNavEntry(icon: Icons.group_outlined, label: AppStrings.users),
    BottomNavEntry(
      icon: Icons.person_outline_rounded,
      label: AppStrings.profile,
    ),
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
