import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_checkbox_row.dart';
import 'package:flutter/material.dart';

class AppCheckboxField extends StatelessWidget {
  const AppCheckboxField({required this.label, this.validator, super.key});

  final String label;
  final FormFieldValidator<bool>? validator;

  @override
  Widget build(BuildContext context) {
    return FormField<bool>(
      initialValue: false,
      validator: validator,
      builder: (field) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCheckboxRow(
            label: label,
            isChecked: field.value ?? false,
            onChanged: field.didChange,
          ),
          if (field.errorText case final error?)
            Text(
              error,
              style: AppTextStyles.caption.copyWith(color: AppColors.danger),
            ),
        ],
      ),
    );
  }
}
