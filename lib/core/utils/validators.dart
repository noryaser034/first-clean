import 'package:first_clean/core/config/validation_strings.dart';
import 'package:first_clean/core/utils/login_id.dart';
import 'package:first_clean/core/utils/phone_number.dart';

abstract final class Validators {
  static const _minPasswordLength = 8;

  static String? firstName(String? value) =>
      _required(value, ValidationStrings.requiredFirstName);

  static String? lastName(String? value) =>
      _required(value, ValidationStrings.requiredLastName);

  static String? phone(String? value) =>
      _required(value, ValidationStrings.requiredPhone) ??
      (PhoneNumber.toLocal(value!) == null
          ? ValidationStrings.invalidPhone
          : null);

  static String? login(String? value) =>
      _required(value, ValidationStrings.requiredPhone) ??
      (LoginId.normalize(value!) == null
          ? ValidationStrings.invalidPhone
          : null);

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
}
