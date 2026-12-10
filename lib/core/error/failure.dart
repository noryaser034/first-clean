import 'package:first_clean/core/config/app_strings.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const Failure._();

  const factory Failure.network() = NetworkFailure;
  const factory Failure.timeout() = TimeoutFailure;
  const factory Failure.unauthorized() = UnauthorizedFailure;
  const factory Failure.tooManyRequests() = TooManyRequestsFailure;
  const factory Failure.server() = ServerFailure;
  const factory Failure.unexpected() = UnexpectedFailure;
  const factory Failure.api({required String serverMessage, String? code}) =
      ApiFailure;

  String get message => switch (this) {
    NetworkFailure() => AppStrings.networkError,
    TimeoutFailure() => AppStrings.timeoutError,
    UnauthorizedFailure() => AppStrings.unauthorizedError,
    TooManyRequestsFailure() => AppStrings.tooManyRequestsError,
    ServerFailure() => AppStrings.serverError,
    UnexpectedFailure() => AppStrings.unexpectedError,
    ApiFailure(:final serverMessage) => serverMessage,
  };
}
