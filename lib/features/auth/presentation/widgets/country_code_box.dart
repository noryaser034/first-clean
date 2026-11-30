import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_radius.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/phone_number.dart';
import 'package:first_clean/features/auth/presentation/auth_dimens.dart';
import 'package:flutter/widgets.dart';

class CountryCodeBox extends StatelessWidget {
  const CountryCodeBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AuthDimens.countryCodeWidth - AppDimens.fieldBorderWidth,
      height: AppDimens.fieldHeight - 2 * AppDimens.fieldBorderWidth,
      margin: const EdgeInsets.only(left: AppDimens.fieldBorderWidth),
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: AppRadius.fieldInnerLeft,
      ),
      foregroundDecoration: const BoxDecoration(
        border: Border(right: BorderSide(color: AppColors.border)),
      ),
      child: Text(
        PhoneNumber.countryCode,
        textDirection: TextDirection.ltr,
        style: AppTextStyles.bodyStrong,
      ),
    );
  }
}
