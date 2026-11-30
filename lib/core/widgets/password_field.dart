import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/field_hint.dart';
import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/core/widgets/password_lock_icon.dart';
import 'package:first_clean/core/widgets/password_visibility_button.dart';
import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.label,
    this.controller,
    this.hint,
    this.textInputAction,
    this.validator,
    this.onSubmitted,
    super.key,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;
  final VoidCallback? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  static const _bullet = '●';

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
        textDirection: _isObscured ? null : TextDirection.ltr,
        textAlign: TextAlign.right,
        onFieldSubmitted: (_) => widget.onSubmitted?.call(),
        textInputAction: widget.textInputAction,
        validator: widget.validator,
        style: AppTextStyles.body,
        obscuringCharacter: _bullet,
        decoration: InputDecoration(
          hint: FieldHint.maybe(widget.hint),
          prefixIcon: const PasswordLockIcon(),
          suffixIcon: PasswordVisibilityButton(
            isObscured: _isObscured,
            onPressed: _toggle,
          ),
        ),
      ),
    );
  }
}
