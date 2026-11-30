import 'package:first_clean/core/config/validation_strings.dart';

abstract final class Validators {
  static const _minPasswordLength = 8;
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _phone = RegExp(r'^01[0125]\d{8}$');

  static String? firstName(String? value) =>
      _required(value, ValidationStrings.requiredFirstName);

  static String? lastName(String? value) =>
      _required(value, ValidationStrings.requiredLastName);

  static String? email(String? value) =>
      _required(value, ValidationStrings.requiredEmail) ??
      _matches(value, _email, ValidationStrings.invalidEmail);

  static String? phone(String? value) =>
      _required(value, ValidationStrings.requiredPhone) ??
      _matches(value, _phone, ValidationStrings.invalidPhone);

  static String? password(String? value) => value == null || value.isEmpty
      ? ValidationStrings.requiredPassword
      : null;

  static String? newPassword(String? value) =>
      password(value) ??
      (value!.length < _minPasswordLength
          ? ValidationStrings.shortPassword
          : null);

  static String? confirmation(String? value, String original) {
    if (value == null || value.isEmpty) {
      return ValidationStrings.requiredConfirmation;
    }
    return value == original ? null : ValidationStrings.passwordMismatch;
  }

  static String? terms(bool? accepted) =>
      accepted ?? false ? null : ValidationStrings.requiredTerms;

  static String? _required(String? value, String message) =>
      value == null || value.trim().isEmpty ? message : null;

  static String? _matches(String? value, RegExp pattern, String message) =>
      pattern.hasMatch(value!.trim()) ? null : message;
}
