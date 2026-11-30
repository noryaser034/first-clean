import 'dart:convert';

const roleClaimUri =
    'http://schemas.microsoft.com/ws/2008/06/identity/claims/role';

String fakeToken(
  Object role, {
  String claim = roleClaimUri,
  Duration lifetime = const Duration(hours: 1),
}) {
  final expiry = DateTime.now().add(lifetime).millisecondsSinceEpoch ~/ 1000;
  String part(Object json) =>
      base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
  return [
    part({'alg': 'none'}),
    part({claim: role, 'exp': expiry}),
    'signature',
  ].join('.');
}
