import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/auth_navigation.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_heading.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_switch_row.dart';
import 'package:first_clean/features/auth/presentation/widgets/login_footer.dart';
import 'package:first_clean/features/auth/presentation/widgets/login_form.dart';
import 'package:first_clean/features/auth/presentation/widgets/login_header.dart';
import 'package:flutter/widgets.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: LoginHeader()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppDimens.authPadding,
            AppDimens.s20,
            AppDimens.authPadding,
            0,
          ),
          sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: _content(context),
          ),
        ),
      ],
    );
  }

  Widget _content(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const AuthHeading(
        title: AuthStrings.welcome,
        subtitle: AuthStrings.loginSubtitle,
        gap: AppDimens.s4,
      ),
      const SizedBox(height: AppDimens.s18),
      const LoginForm(),
      const SizedBox(height: AppDimens.s24),
      AuthSwitchRow(
        question: AuthStrings.noAccount,
        linkLabel: AuthStrings.createAccountLink,
        onPressed: context.openRegister,
      ),
      const Spacer(),
      const LoginFooter(),
      const SizedBox(height: AuthDimens.footerBottom),
    ],
  );
}
