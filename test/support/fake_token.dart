import 'dart:convert';

const roleClaimUri =
    'http://schemas.microsoft.com/ws/2008/06/identity/claims/role';

const nameClaimUri =
    'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name';

Map<String, Object?> loginBody(String accessToken, {String? refreshToken}) => {
  'isSuccess': true,
  'data': {
    'personID': 2,
    'firstName': 'محمد',
    'lastName': 'علي',
    'role': 'User',
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'email': '01012345678@firstclean.invalid',
  },
  'errorCode': null,
  'message': 'Login completed',
};

String fakeToken(
  Object role, {
  String claim = roleClaimUri,
  String? name,
  Duration lifetime = const Duration(hours: 1),
}) {
  final expiry = DateTime.now().add(lifetime).millisecondsSinceEpoch ~/ 1000;
  String part(Object json) =>
      base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
  return [
    part({'alg': 'none'}),
    part({claim: role, nameClaimUri: ?name, 'exp': expiry}),
    'signature',
  ].join('.');
}
