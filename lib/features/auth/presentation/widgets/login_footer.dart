import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:flutter/widgets.dart';

class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      AuthStrings.sameScreenNote,
      textAlign: TextAlign.center,
      style: AppTextStyles.caption,
    );
  }
}
