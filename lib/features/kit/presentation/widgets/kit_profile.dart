import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/widgets/profile_header.dart';
import 'package:first_clean/core/widgets/stat_entry.dart';
import 'package:first_clean/core/widgets/stats_card.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_menu.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:flutter/material.dart';

class KitProfile extends StatelessWidget {
  const KitProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return KitSection(
      title: KitStrings.profile,
      isFullWidth: true,
      children: [
        ProfileHeader(
          title: AppStrings.profile,
          name: KitStrings.userName,
          phone: KitStrings.phoneValue,
          badgeLabel: KitStrings.adminBadge,
          stats: StatsCard(entries: _entries),
        ),
        const KitMenu(),
      ],
    );
  }

  List<StatEntry> get _entries => [
    const StatEntry(
      value: '12',
      label: KitStrings.ordersCount,
      color: AppColors.primary,
    ),
    const StatEntry(
      value: '1',
      label: KitStrings.currentOrder,
      color: AppColors.info,
    ),
    StatEntry(
      value: MoneyFormatter.format(1240),
      label: KitStrings.ordersTotal,
      color: AppColors.success,
    ),
  ];
}
