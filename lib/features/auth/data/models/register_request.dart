import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_request.freezed.dart';
part 'register_request.g.dart';

@Freezed(toStringOverride: false)
abstract class RegisterRequest with _$RegisterRequest {
  const factory RegisterRequest({
    required String firstName,
    required String lastName,
    required String email,
    required String role,
    required String password,
    required String phoneNumber,
  }) = _RegisterRequest;

  factory RegisterRequest.fromEntity(Registration registration) =>
      RegisterRequest(
        firstName: registration.firstName,
        lastName: registration.lastName,
        email: registration.email,
        role: UserRole.user.apiName,
        password: registration.password,
        phoneNumber: registration.phoneNumber,
      );

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);
}
