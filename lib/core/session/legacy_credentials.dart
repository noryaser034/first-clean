import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LegacyCredentials {
  const LegacyCredentials(this._storage);

  static const keys = ['credential_login', 'credential_password'];

  static const _options = IOSOptions(
    accessibility: KeychainAccessibility.first_unlock_this_device,
  );

  final FlutterSecureStorage _storage;

  Future<void> purge() async {
    for (final key in keys) {
      await _storage.delete(key: key, iOptions: _options);
    }
  }
}
