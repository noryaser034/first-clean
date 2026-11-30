abstract final class AuthHeader {
  static const name = 'Authorization';

  static String of(String token) => 'Bearer $token';
}
