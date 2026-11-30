import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/core/widgets/password_visibility_button.dart';
import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.label,
    this.controller,
    this.hint,
    this.textInputAction,
    this.validator,
    super.key,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _isObscured = true;

  void _toggle() => setState(() => _isObscured = !_isObscured);

  @override
  Widget build(BuildContext context) {
    return FieldLabel(
      label: widget.label,
      child: TextFormField(
        controller: widget.controller,
        obscureText: _isObscured,
        enableSuggestions: false,
        autocorrect: false,
        textInputAction: widget.textInputAction,
        validator: widget.validator,
        style: AppTextStyles.body,
        decoration: InputDecoration(
          hintText: widget.hint,
          prefixIcon: const Icon(
            Icons.lock_outline_rounded,
            size: AppDimens.icon,
          ),
          suffixIcon: PasswordVisibilityButton(
            isObscured: _isObscured,
            onPressed: _toggle,
          ),
        ),
      ),
    );
  }
}
