import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/core/session/token_storage.dart';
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late TokenStorage storage;
  late FakeAdapter adapter;

  AuthRepositoryImpl build(
    Reply reply, {
    Map<String, String> stored = const {},
  }) {
    FlutterSecureStorage.setMockInitialValues({...stored});
    storage = const TokenStorage(FlutterSecureStorage());
    adapter = FakeAdapter({Endpoints.login: reply, Endpoints.register: reply});
    final dio = DioFactory.create([])..httpClientAdapter = adapter;
    return AuthRepositoryImpl(AuthRemoteDataSource(dio), storage);
  }

  test('login sends the documented body and stores the token', () async {
    final token = fakeToken('SuperAdmin');
    final tokens = {'accessToken': token, 'refreshToken': 'r'};
    final wrapped = {'isSuccess': true, 'data': tokens};
    for (final body in [tokens, wrapped]) {
      final result = await build((status: 200, body: body)).login(credentials);
      expect(
        result,
        const Right<Failure, Session>(Session(role: UserRole.superAdmin)),
      );
      expect(await storage.read(), token);
      expect(adapter.sent[Endpoints.login], {
        'email': 'a@b.co',
        'passwordHash': 'secret12',
      });
    }
  });

  test('login maps the plain text rejection', () async {
    final result = await build((status: 400, body: 'Invalid credentials'))
        .login(credentials);
    expect(
      result.getLeft().toNullable(),
      const Failure.api(serverMessage: 'Invalid credentials'),
    );
  });

  test('login rejects unusable tokens without storing them', () async {
    for (final token in [
      fakeToken('Driver'),
      fakeToken('User', lifetime: -const Duration(hours: 1)),
      'garbage',
    ]) {
      final result = await build((status: 200, body: {'accessToken': token}))
          .login(credentials);
      expect(result.isLeft(), isTrue);
      expect(await storage.read(), isNull);
    }
  });

  test('register always sends the customer role', () async {
    final repository = build((status: 200, body: {'isSuccess': true}));
    expect((await repository.register(registration)).isRight(), isTrue);
    expect(adapter.sent[Endpoints.register], {
      'firstName': 'محمد',
      'lastName': 'علي',
      'email': 'a@b.co',
      'role': 'User',
      'password': 'secret12',
      'phoneNumber': '01012345678',
    });
  });

  test('register surfaces a rejected envelope', () async {
    final result = await build((
      status: 200,
      body: {'isSuccess': false, 'message': 'Email exists'},
    )).register(registration);
    expect(
      result.getLeft().toNullable(),
      const Failure.api(serverMessage: 'Email exists'),
    );
  });

  test('restore reads both role claims and clears dead tokens', () async {
    const reply = (status: 200, body: {});
    Future<Session?> restore(String token) async {
      final repository = build(reply, stored: {'access_token': token});
      return (await repository.restoreSession()).toNullable()!.toNullable();
    }

    expect(
      await restore(fakeToken('User', claim: 'role')),
      const Session(role: UserRole.user),
    );
    expect(
      await restore(fakeToken(['Admin'])),
      const Session(role: UserRole.admin),
    );
    expect(await restore('garbage'), isNull);
    expect(await storage.read(), isNull);
  });
}
