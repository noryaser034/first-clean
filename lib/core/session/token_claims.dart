import 'package:first_clean/core/session/user_role.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

abstract final class TokenClaims {
  static const _roleClaims = [
    'role',
    'http://schemas.microsoft.com/ws/2008/06/identity/claims/role',
  ];

  static const _firstNameClaims = [
    'given_name',
    'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/givenname',
  ];

  static UserRole? role(String token) {
    final claims = JwtDecoder.tryDecode(token);
    if (claims == null) return null;
    return _roleClaims
        .map((claim) => UserRole.fromApi(_firstValue(claims[claim])))
        .nonNulls
        .firstOrNull;
  }

  static String? firstName(String token) {
    final claims = JwtDecoder.tryDecode(token);
    if (claims == null) return null;
    return _firstNameClaims
        .map((claim) => _firstValue(claims[claim])?.trim())
        .nonNulls
        .where((name) => name.isNotEmpty)
        .firstOrNull;
  }

  static bool isExpired(String token) {
    final seconds = JwtDecoder.tryDecode(token)?['exp'];
    return seconds is num &&
        seconds * Duration.millisecondsPerSecond <=
            DateTime.now().millisecondsSinceEpoch;
  }

  static String? _firstValue(Object? claim) => switch (claim) {
    final String role => role,
    [final String role, ...] => role,
    _ => null,
  };
}
