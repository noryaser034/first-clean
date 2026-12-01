import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/menu_group.dart';
import 'package:first_clean/core/widgets/menu_row.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:flutter/material.dart';

class SettingsMenu extends StatelessWidget {
  const SettingsMenu({super.key});

  @override
  Widget build(BuildContext context) => const MenuGroup(
    title: ProfileStrings.settings,
    rows: [
      MenuRow(
        icon: AppAssets.language,
        title: ProfileStrings.language,
        value: ProfileStrings.arabic,
      ),
    ],
  );
}
