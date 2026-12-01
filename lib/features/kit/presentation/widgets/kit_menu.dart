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
            icon: Icons.person_outline_rounded,
            title: KitStrings.personalInfo,
            onTap: () {},
          ),
          MenuRow(
            icon: Icons.location_on_outlined,
            title: KitStrings.addresses,
            value: KitStrings.addressesCount,
            onTap: () {},
          ),
          const MenuRow(
            icon: Icons.lock_outline_rounded,
            title: KitStrings.changePassword,
          ),
        ],
      ),
    );
  }
}
