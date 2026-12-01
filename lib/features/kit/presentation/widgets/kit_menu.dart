import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/menu_group.dart';
import 'package:first_clean/core/widgets/menu_row.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:flutter/material.dart';

class KitMenu extends StatelessWidget {
  const KitMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
      child: MenuGroup(
        title: KitStrings.account,
        rows: [
          MenuRow(
            icon: AppAssets.user,
            title: KitStrings.personalInfo,
            onTap: () {},
          ),
          MenuRow(
            icon: AppAssets.location,
            title: KitStrings.addresses,
            value: KitStrings.addressesCount,
            onTap: () {},
          ),
          const MenuRow(icon: AppAssets.lock, title: KitStrings.changePassword),
        ],
      ),
    );
  }
}
