import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:flutter/widgets.dart';

class ContactRow extends StatelessWidget {
  const ContactRow({required this.icon, required this.text, super.key});

  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: AppDimens.contactRow),
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.cardPadding),
      child: Row(
        children: [
          SvgIcon(icon, color: AppColors.primary),
          const SizedBox(width: AppDimens.s10),
          Expanded(child: Text(text, style: AppTextStyles.bodySmall)),
        ],
      ),
    );
  }
}
