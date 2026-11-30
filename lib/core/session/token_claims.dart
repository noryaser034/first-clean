import 'package:first_clean/core/session/user_role.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

abstract final class TokenClaims {
  static const _roleClaims = [
    'role',
    'http://schemas.microsoft.com/ws/2008/06/identity/claims/role',
  ];

  static UserRole? role(String token) {
    final claims = JwtDecoder.tryDecode(token);
    if (claims == null) return null;
    return _roleClaims
        .map((claim) => UserRole.fromApi(_firstValue(claims[claim])))
        .nonNulls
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
