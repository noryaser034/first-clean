import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/auth/presentation/auth_navigation.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_heading.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_switch_row.dart';
import 'package:first_clean/features/auth/presentation/widgets/register_form.dart';
import 'package:flutter/widgets.dart';

class RegisterBody extends StatelessWidget {
  const RegisterBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.authPadding,
        AppDimens.s8,
        AppDimens.authPadding,
        AppDimens.s32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AuthHeading(
            title: AppStrings.register,
            subtitle: AuthStrings.registerSubtitle,
            gap: AppDimens.s2,
          ),
          const SizedBox(height: AppDimens.s16),
          const RegisterForm(),
          const SizedBox(height: AppDimens.s18),
          AuthSwitchRow(
            question: AuthStrings.haveAccount,
            linkLabel: AuthStrings.loginLink,
            onPressed: context.backToLogin,
          ),
        ],
      ),
    );
  }
}
