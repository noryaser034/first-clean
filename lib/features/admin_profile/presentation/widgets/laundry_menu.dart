import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/menu_group.dart';
import 'package:first_clean/core/widgets/menu_row.dart';
import 'package:first_clean/features/admin_profile/presentation/admin_profile_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LaundryMenu extends StatelessWidget {
  const LaundryMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return MenuGroup(
      title: AdminProfileStrings.laundry,
      rows: [
        MenuRow(
          icon: AppAssets.store,
          title: AdminProfileStrings.itemsAndServices,
          onTap: () => context.go(Routes.adminItems),
        ),
        MenuRow(
          icon: AppAssets.ticket,
          title: AppStrings.newCoupon,
          onTap: () => context.go(Routes.adminCoupons),
        ),
        MenuRow(
          icon: AppAssets.users,
          title: AppStrings.users,
          onTap: () => context.go(Routes.adminUsers),
        ),
      ],
    );
  }
}
