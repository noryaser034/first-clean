import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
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
        textInputAction: textInputAction,
        validator: validator,
        style: AppTextStyles.body,
        decoration: InputDecoration(
          hintText: hint,
          suffixIcon: icon == null ? null : Icon(icon, size: AppDimens.icon),
        ),
      ),
    );
  }
}
