import 'package:first_clean/core/config/auth_api.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_tokens.freezed.dart';

@Freezed(toStringOverride: false)
abstract class AuthTokens with _$AuthTokens {
  const factory AuthTokens({
    required String access,
    String? refresh,
    String? lastName,
    String? email,
  }) = _AuthTokens;

  factory AuthTokens.fromBody(Object? body) => switch (body) {
    {AuthApi.data: final Map<String, dynamic> data} => AuthTokens._fromMap(
      data,
    ),
    _ => throw const FormatException(),
  };

  factory AuthTokens._fromMap(Map<String, dynamic> json) {
    final access = json[AuthApi.accessToken];
    final refresh = json[AuthApi.refreshToken];
    final lastName = json[AuthApi.lastName];
    final email = json[AuthApi.email];
    if (access is! String) throw const FormatException();
    return AuthTokens(
      access: access,
      refresh: refresh as String?,
      lastName: lastName is String ? lastName : null,
      email: email is String ? email : null,
    );
  }
}
