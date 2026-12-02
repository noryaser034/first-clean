import 'dart:convert';

import 'demo_people.dart';

abstract final class DemoAuth {
  static const _roleClaim =
      'http://schemas.microsoft.com/ws/2008/06/identity/claims/role';
  static const _nameClaim =
      'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name';

  static Map<String, Object?> login(Object? request) {
    final login = request is Map ? '${request['phoneNumber'] ?? ''}' : '';
    final person = DemoPeople.byPhone(login);
    return {
      'personID': person['personID'],
      'firstName': person['firstName'],
      'lastName': person['lastName'],
      'role': person['role'],
      'email': person['email'],
      'accessToken': _token(person),
      'refreshToken': 'demo-refresh',
    };
  }

  static String _token(Map<String, Object?> person) {
    final expiry = DateTime.now().add(const Duration(days: 30));
    String part(Object json) =>
        base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
    return [
      part({'alg': 'none'}),
      part({
        _roleClaim: person['role'],
        _nameClaim: person['firstName'],
        'exp': expiry.millisecondsSinceEpoch ~/ 1000,
      }),
      'demo',
    ].join('.');
  }
}
