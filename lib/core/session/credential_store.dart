import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

typedef StoredCredentials = ({String login, String password});

@lazySingleton
class CredentialStore {
  const CredentialStore(this._storage);

  static const _loginKey = 'credential_login';
  static const _passwordKey = 'credential_password';

  static const _options = IOSOptions(
    accessibility: KeychainAccessibility.first_unlock_this_device,
  );

  final FlutterSecureStorage _storage;

  Future<void> save(StoredCredentials credentials) async {
    await _storage.write(
      key: _loginKey,
      value: credentials.login,
      iOptions: _options,
    );
    await _storage.write(
      key: _passwordKey,
      value: credentials.password,
      iOptions: _options,
    );
  }

  Future<StoredCredentials?> read() async {
    final login = await _storage.read(key: _loginKey, iOptions: _options);
    final password = await _storage.read(key: _passwordKey, iOptions: _options);
    return login == null || password == null
        ? null
        : (login: login, password: password);
  }

  Future<void> clear() async {
    await _storage.delete(key: _loginKey, iOptions: _options);
    await _storage.delete(key: _passwordKey, iOptions: _options);
  }
}
