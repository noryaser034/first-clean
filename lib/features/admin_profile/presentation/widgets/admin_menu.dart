import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_profile/presentation/widgets/admin_account_menu.dart';
import 'package:first_clean/features/admin_profile/presentation/widgets/laundry_menu.dart';
import 'package:first_clean/features/auth/presentation/widgets/session_logout_button.dart';
import 'package:first_clean/features/profile/presentation/profile_dimens.dart';
import 'package:flutter/widgets.dart';

class AdminMenu extends StatelessWidget {
  const AdminMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AdminAccountMenu(),
          SizedBox(height: ProfileDimens.groupGap),
          LaundryMenu(),
          SizedBox(height: AppDimens.s20),
          SessionLogoutButton(),
        ],
      ),
    );
  }
}
