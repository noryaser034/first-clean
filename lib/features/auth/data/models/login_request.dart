import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request.freezed.dart';
part 'login_request.g.dart';

@Freezed(toStringOverride: false)
abstract class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    required String email,
    required String passwordHash,
  }) = _LoginRequest;

  factory LoginRequest.fromEntity(Credentials credentials) => LoginRequest(
    email: credentials.email,
    passwordHash: credentials.password,
  );

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}
