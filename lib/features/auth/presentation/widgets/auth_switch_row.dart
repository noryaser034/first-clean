import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_text_link.dart';
import 'package:flutter/widgets.dart';

class AuthSwitchRow extends StatelessWidget {
  const AuthSwitchRow({
    required this.question,
    required this.linkLabel,
    required this.onPressed,
    super.key,
  });

  final String question;
  final String linkLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppDimens.s8,
      children: [
        Text(
          question,
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
        ),
        AppTextLink(label: linkLabel, onPressed: onPressed),
      ],
    );
  }
}
