abstract final class AuthHeader {
  static const name = 'Authorization';

  static const _scheme = 'Bearer ';

  static String of(String token) => '$_scheme$token';

  static String? tokenOf(Map<String, dynamic> headers) {
    final value = headers[name];
    return value is String && value.startsWith(_scheme)
        ? value.substring(_scheme.length)
        : null;
  }
}
