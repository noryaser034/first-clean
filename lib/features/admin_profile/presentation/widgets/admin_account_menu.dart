import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/menu_group.dart';
import 'package:first_clean/core/widgets/menu_row.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminAccountMenu extends StatelessWidget {
  const AdminAccountMenu({super.key});

  @override
  Widget build(BuildContext context) => MenuGroup(
    title: ProfileStrings.account,
    rows: [
      MenuRow(
        icon: AppAssets.user,
        title: ProfileStrings.personalInfo,
        onTap: () => context.go(Routes.adminProfileDetails),
      ),
    ],
  );
}
