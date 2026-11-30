import 'package:first_clean/core/widgets/app_switch.dart';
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
        icon: Icons.notifications_outlined,
        title: ProfileStrings.notifications,
        trailing: AppSwitch(value: true, onChanged: null),
      ),
      MenuRow(
        icon: Icons.language_rounded,
        title: ProfileStrings.language,
        value: ProfileStrings.arabic,
      ),
    ],
  );
}
