import 'package:dio/dio.dart';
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

import 'package:first_clean/core/session/credential_store.dart';

import '../../support/fake_token.dart';

const _phone = '01012345678';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storage = SessionStorage(FlutterSecureStorage());
  const creds = CredentialStore(FlutterSecureStorage());

  AuthRepositoryImpl build(FakeAdapter adapter) {
    FlutterSecureStorage.setMockInitialValues({});
    final dio = DioFactory.create([])..httpClientAdapter = adapter;
    return AuthRepositoryImpl(
      AuthRemoteDataSource(dio),
      storage,
      const CredentialStore(FlutterSecureStorage()),
    );
  }

  test('login stores both tokens and the login', () async {
    final token = fakeToken('SuperAdmin', name: 'نور');
    final adapter = FakeAdapter({
      AuthApi.loginPath: (
        status: 200,
        body: loginBody(
          token,
          refreshToken: 'r',
          email: 'owner@firstclean.com',
        ),
      ),
    });
    final result = await build(adapter).login(credentials);
    const session = Session(
      role: UserRole.superAdmin,
      login: _phone,
      firstName: 'نور',
      lastName: 'علي',
    );
    expect(result, const Right<Failure, Session>(session));
    final stored = await storage.read();
    expect(stored?.accessToken, token);
    expect(stored?.refreshToken, 'r');
    expect(stored?.login, _phone);
    expect(stored?.email, 'owner@firstclean.com');
    expect(adapter.sent[AuthApi.loginPath], {
      'phoneNumber': _phone,
      'password': 'secret12',
    });
    expect(await creds.read(), (login: _phone, password: 'secret12'));
  });

  test('login maps the plain text rejection and clears credentials', () async {
    const reply = (status: 400, body: 'Invalid credentials');
    final repository = build(FakeAdapter({AuthApi.loginPath: reply}));
    await creds.save((login: _phone, password: 'old'));
    final result = await repository.login(credentials);
    expect(
      result.getLeft().toNullable(),
      const Failure.api(serverMessage: 'Invalid credentials'),
    );
    expect(await creds.read(), isNull);
  });

  test('a network failure keeps saved credentials', () async {
    final repository = build(
      FakeAdapter.responding(
        (request) => throw DioException.connectionError(
          requestOptions: request,
          reason: 'offline',
        ),
      ),
    );
    await creds.save((login: _phone, password: 'secret12'));
    final result = await repository.login(credentials);
    expect(result.getLeft().toNullable(), const Failure.network());
    expect(await creds.read(), (login: _phone, password: 'secret12'));
  });

  test('logout clears the session and credentials', () async {
    final repository = build(FakeAdapter(const {}));
    await creds.save((login: _phone, password: 'secret12'));
    await repository.logout();
    expect(await creds.read(), isNull);
  });

  test('login rejects unusable tokens without storing them', () async {
    for (final token in [fakeToken('Driver'), 'garbage']) {
      final reply = (status: 200, body: loginBody(token));
      final result = await build(FakeAdapter({AuthApi.loginPath: reply}))
          .login(credentials);
      expect(result.isLeft(), isTrue);
      expect(await storage.read(), isNull);
    }
  });
}
