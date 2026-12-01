import 'dart:convert';

import 'package:first_clean/core/session/session_storage.dart';
import 'package:first_clean/core/session/stored_session.dart';

Map<String, String> storedValues(
  String accessToken, {
  String? refreshToken = 'refresh-1',
  String login = '01012345678',
  String? lastName,
  String? email,
}) => {
  SessionStorage.key: jsonEncode(
    StoredSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      login: login,
      lastName: lastName,
      email: email,
    ).toJson(),
  ),
};
