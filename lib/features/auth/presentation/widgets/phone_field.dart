import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/widgets/country_code_box.dart';
import 'package:flutter/material.dart';

class PhoneField extends StatelessWidget {
  const PhoneField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return FieldLabel(
      label: AuthStrings.phone,
      child: Row(
        textDirection: TextDirection.ltr,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CountryCodeBox(),
          const SizedBox(width: AppDimens.s8),
          Expanded(child: _input()),
        ],
      ),
    );
  }

  Widget _input() => TextFormField(
    controller: controller,
    keyboardType: TextInputType.phone,
    textInputAction: TextInputAction.next,
    textDirection: TextDirection.ltr,
    textAlign: TextAlign.left,
    validator: Validators.phone,
    style: AppTextStyles.body,
  );
}
