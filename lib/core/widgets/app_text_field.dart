import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/field_hint.dart';
import 'package:first_clean/core/widgets/field_label.dart';
import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    this.controller,
    this.hint,
    this.trailingIcon,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onTap,
    this.readOnly = false,
    this.isLatin = false,
    super.key,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final IconData? trailingIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool isLatin;

  @override
  Widget build(BuildContext context) {
    final icon = trailingIcon;
    return FieldLabel(
      label: label,
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        keyboardType: keyboardType,
        textDirection: isLatin ? TextDirection.ltr : null,
        textAlign: isLatin ? TextAlign.right : TextAlign.start,
        textInputAction: textInputAction,
        validator: validator,
        style: AppTextStyles.body,
        decoration: InputDecoration(
          hint: FieldHint.maybe(hint),
          suffixIcon: icon == null ? null : Icon(icon, size: AppDimens.icon),
        ),
      ),
    );
  }
}
