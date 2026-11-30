import 'package:first_clean/core/config/auth_api.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_tokens.freezed.dart';

@Freezed(toStringOverride: false)
abstract class AuthTokens with _$AuthTokens {
  const factory AuthTokens({required String access, String? refresh}) =
      _AuthTokens;

  factory AuthTokens.fromBody(Object? body) => switch (body) {
    {'data': final Map<String, dynamic> data} => AuthTokens._fromMap(data),
    final Map<String, dynamic> tokens => AuthTokens._fromMap(tokens),
    _ => throw const FormatException(),
  };

  factory AuthTokens._fromMap(Map<String, dynamic> json) {
    final access = json[AuthApi.accessToken];
    final refresh = json[AuthApi.refreshToken];
    if (access is! String) throw const FormatException();
    return AuthTokens(access: access, refresh: refresh as String?);
  }
}
