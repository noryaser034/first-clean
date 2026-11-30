import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/auth/presentation/widgets/session_logout_button.dart';
import 'package:first_clean/features/profile/presentation/profile_dimens.dart';
import 'package:first_clean/features/profile/presentation/widgets/account_menu.dart';
import 'package:first_clean/features/profile/presentation/widgets/settings_menu.dart';
import 'package:flutter/widgets.dart';

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AccountMenu(),
          SizedBox(height: ProfileDimens.groupGap),
          SettingsMenu(),
          SizedBox(height: ProfileDimens.logoutGap),
          SessionLogoutButton(),
        ],
      ),
    );
  }
}
