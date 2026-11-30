import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

abstract final class SessionDecoder {
  static const _roleClaims = [
    'role',
    'http://schemas.microsoft.com/ws/2008/06/identity/claims/role',
  ];

  static Session? decode(String token) {
    final claims = JwtDecoder.tryDecode(token);
    if (claims == null || _isExpired(claims['exp'])) return null;
    final role = _roleClaims
        .map((claim) => UserRole.fromApi(_firstValue(claims[claim])))
        .nonNulls
        .firstOrNull;
    return role == null ? null : Session(role: role);
  }

  static String? _firstValue(Object? claim) => switch (claim) {
    final String role => role,
    [final String role, ...] => role,
    _ => null,
  };

  static bool _isExpired(Object? seconds) =>
      seconds is num &&
      seconds * Duration.millisecondsPerSecond <=
          DateTime.now().millisecondsSinceEpoch;
}
