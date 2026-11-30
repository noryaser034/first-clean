import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_text_link.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:flutter/widgets.dart';

class ForgotPasswordLink extends StatelessWidget {
  const ForgotPasswordLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AuthDimens.forgotPasswordRow,
      alignment: AlignmentDirectional.centerEnd,
      padding: const EdgeInsets.only(bottom: AppDimens.s4),
      child: AppTextLink(
        label: AuthStrings.forgotPassword,
        style: AppTextStyles.labelStrong,
        onPressed: null,
      ),
    );
  }
}
