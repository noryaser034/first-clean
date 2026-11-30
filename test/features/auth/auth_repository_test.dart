import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:first_clean/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import '../../support/auth_fixtures.dart';
import '../../support/fake_adapter.dart';
import '../../support/fake_token.dart';

const _phone = '01012345678';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storage = SessionStorage(FlutterSecureStorage());

  AuthRepositoryImpl build(FakeAdapter adapter) {
    FlutterSecureStorage.setMockInitialValues({});
    final dio = DioFactory.create([])..httpClientAdapter = adapter;
    return AuthRepositoryImpl(AuthRemoteDataSource(dio), storage);
  }

  test('login stores both tokens and the phone', () async {
    final token = fakeToken('SuperAdmin');
    final tokens = {'accessToken': token, 'refreshToken': 'r'};
    final wrapped = {'isSuccess': true, 'data': tokens};
    for (final body in [tokens, wrapped]) {
      final adapter = FakeAdapter({
        AuthApi.loginPath: (status: 200, body: body),
      });
      final result = await build(adapter).login(credentials);
      const session = Session(role: UserRole.superAdmin, phone: _phone);
      expect(result, const Right<Failure, Session>(session));
      final stored = await storage.read();
      expect(stored?.accessToken, token);
      expect(stored?.refreshToken, 'r');
      expect(stored?.phone, _phone);
      expect(adapter.sent[AuthApi.loginPath], {
        'email': _phone,
        'passwordHash': 'secret12',
      });
    }
  });

  test('login maps the plain text rejection', () async {
    const reply = (status: 400, body: 'Invalid credentials');
    final result = await build(FakeAdapter({AuthApi.loginPath: reply}))
        .login(credentials);
    expect(
      result.getLeft().toNullable(),
      const Failure.api(serverMessage: 'Invalid credentials'),
    );
  });

  test('login rejects unusable tokens without storing them', () async {
    for (final token in [fakeToken('Driver'), 'garbage']) {
      final reply = (status: 200, body: {'accessToken': token});
      final result = await build(FakeAdapter({AuthApi.loginPath: reply}))
          .login(credentials);
      expect(result.isLeft(), isTrue);
      expect(await storage.read(), isNull);
    }
  });
}
