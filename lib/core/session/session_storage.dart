import 'dart:convert';

import 'package:first_clean/core/session/stored_session.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SessionStorage {
  const SessionStorage(this._storage);

  static const key = 'session';

  final FlutterSecureStorage _storage;

  Future<StoredSession?> read() async {
    final stored = await _storage.read(key: key);
    return stored == null ? null : _decode(stored);
  }

  Future<void> write(StoredSession session) =>
      _storage.write(key: key, value: jsonEncode(session.toJson()));

  Future<void> clear() => _storage.delete(key: key);

  StoredSession? _decode(String stored) {
    try {
      return StoredSession.fromJson(jsonDecode(stored) as Map<String, dynamic>);
    } on Object {
      return null;
    }
  }
}
