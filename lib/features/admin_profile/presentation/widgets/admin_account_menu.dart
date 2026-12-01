import 'package:first_clean/core/widgets/menu_group.dart';
import 'package:first_clean/core/widgets/menu_row.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:flutter/material.dart';

class AdminAccountMenu extends StatelessWidget {
  const AdminAccountMenu({super.key});

  @override
  Widget build(BuildContext context) => const MenuGroup(
    title: ProfileStrings.account,
    rows: [
      MenuRow(
        icon: Icons.person_outline_rounded,
        title: ProfileStrings.personalInfo,
      ),
      MenuRow(
        icon: Icons.lock_outline_rounded,
        title: ProfileStrings.changePassword,
      ),
    ],
  );
}
