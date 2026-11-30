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
    BottomNavEntry(icon: Icons.home_outlined, label: AppStrings.home),
    BottomNavEntry(
      icon: Icons.receipt_long_outlined,
      label: AppStrings.myOrders,
    ),
    BottomNavEntry(icon: Icons.shopping_cart_outlined, label: AppStrings.cart),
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
    labelSize: BottomNavLabelSize.regular,
  );
}
