import 'package:first_clean/core/session/credential_store.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const store = CredentialStore(FlutterSecureStorage());

  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test('saves and reads the credentials', () async {
    expect(await store.read(), isNull);
    await store.save((login: '01000000101', password: 'secret12'));
    expect(await store.read(), (login: '01000000101', password: 'secret12'));
  });

  test('clears the credentials', () async {
    await store.save((login: '01000000101', password: 'secret12'));
    await store.clear();
    expect(await store.read(), isNull);
  });

  test('reads null when only one half is present', () async {
    FlutterSecureStorage.setMockInitialValues({
      'credential_login': '01000000101',
    });
    expect(await store.read(), isNull);
  });
}
