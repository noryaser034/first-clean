import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/half_width_row.dart';
import 'package:first_clean/core/widgets/password_field.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:flutter/material.dart';

class KitFields extends StatelessWidget {
  const KitFields({super.key});

  @override
  Widget build(BuildContext context) {
    return const KitSection(
      title: KitStrings.fields,
      children: [
        AppTextField(
          label: KitStrings.phone,
          hint: KitStrings.phoneValue,
          trailing: SvgIcon(AppAssets.phone),
          isLatin: true,
          keyboardType: TextInputType.phone,
        ),
        PasswordField(
          label: KitStrings.password,
          hint: KitStrings.passwordHint,
        ),
        HalfWidthRow(
          start: AppTextField(
            label: KitStrings.buildingNumber,
            hint: KitStrings.buildingValue,
          ),
          end: AppTextField(
            label: KitStrings.apartmentNumber,
            hint: KitStrings.apartmentValue,
          ),
        ),
      ],
    );
  }
}
