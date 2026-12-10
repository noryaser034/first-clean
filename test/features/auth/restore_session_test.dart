import 'package:dio/dio.dart';
import 'package:first_clean/core/session/legacy_credentials.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:first_clean/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_token.dart';
import '../../support/stored_values.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storage = SessionStorage(FlutterSecureStorage());
  const expired = Duration(hours: -1);

  Future<Session?> restore(Map<String, String> stored) async {
    FlutterSecureStorage.setMockInitialValues(stored);
    final repository = AuthRepositoryImpl(
      AuthRemoteDataSource(Dio()),
      storage,
      const LegacyCredentials(FlutterSecureStorage()),
    );
    return (await repository.restoreSession()).toNullable()!.toNullable();
  }

  Session session(UserRole role) => Session(role: role, login: '01012345678');

  test('reads both role claims', () async {
    expect(
      await restore(storedValues(fakeToken('User', claim: 'role'))),
      session(UserRole.user),
    );
    expect(
      await restore(storedValues(fakeToken(['Admin']))),
      session(UserRole.admin),
    );
  });

  test('reads the first name', () async {
    final restored = await restore(
      storedValues(fakeToken('User', name: 'محمد')),
    );
    expect(restored?.firstName, 'محمد');
  });

  test('an expired token survives only with a refresh token', () async {
    final token = fakeToken('User', lifetime: expired);
    expect(await restore(storedValues(token)), session(UserRole.user));
    expect(await restore(storedValues(token, refreshToken: null)), isNull);
    expect(await storage.read(), isNull);
  });

  test('a session without a phone login is cleared', () async {
    final stored = storedValues(fakeToken('Admin'), login: 'admin@mail.com');
    expect(await restore(stored), isNull);
    expect(await storage.read(), isNull);
  });

  test('a restart deletes saved credentials and keeps the session', () async {
    final restored = await restore({
      ...storedValues(fakeToken('User')),
      for (final key in LegacyCredentials.keys) key: 'saved',
    });
    expect(restored, session(UserRole.user));
    final saved = await const FlutterSecureStorage().readAll();
    expect(saved.keys, [SessionStorage.key]);
  });

  test('unreadable sessions are cleared', () async {
    expect(await restore(storedValues('garbage')), isNull);
    expect(await restore({SessionStorage.key: 'not json'}), isNull);
    expect(await storage.read(), isNull);
  });
}
