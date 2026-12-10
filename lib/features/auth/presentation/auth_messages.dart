import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';

abstract final class AuthMessages {
  static const _serverMessages = {
    'Invalid credentials': AuthStrings.invalidCredentials,
    'Email already exists': AuthStrings.phoneTaken,
  };

  static String registered({required bool isRateLimited}) => isRateLimited
      ? AuthStrings.accountCreatedWait
      : AuthStrings.accountCreated;

  static String of(Failure failure) => switch (failure) {
    ApiFailure(:final serverMessage) =>
      _serverMessages[serverMessage] ?? serverMessage,
    _ => failure.message,
  };
}
