import 'dart:async';

import 'package:first_clean/core/config/auth_api.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_adapter.dart';
import '../../support/refresh_harness.dart';
import '../../support/stored_values.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('concurrent 401s share one refresh and are all retried', () async {
    final gate = Completer<Reply>();
    setUpWith(() => gate.future);
    final calls = [
      for (final path in ['/a', '/b', '/c'])
        dio.get<Map<String, dynamic>>(path),
    ];
    await Future<void>.delayed(const Duration(milliseconds: 20));
    gate.complete((status: 200, body: renewed));
    final responses = await Future.wait(calls);
    expect(responses.map((r) => r.data!['path']), ['/a', '/b', '/c']);
    expect(refreshes, 1);
    expect(expirations, 0);
    expect(adapter.sent[AuthApi.refreshPath], {
      'email': '01012345678@firstclean.invalid',
      'refreshToken': 'refresh-1',
    });
    final stored = await storage.read();
    expect(stored?.accessToken, 'new');
    expect(stored?.refreshToken, 'refresh-2');
  });

  test('refresh uses the stored real email when present', () async {
    setUpWith(
      () async => (status: 200, body: renewed),
      stored: storedValues('old', email: 'owner@firstclean.com'),
    );
    await dio.get<Object?>('/a');
    expect(adapter.sent[AuthApi.refreshPath], {
      'email': 'owner@firstclean.com',
      'refreshToken': 'refresh-1',
    });
  });

  test('a failed refresh falls back to a silent re-login', () async {
    setUpWith(
      () async => (status: 400, body: {'isSuccess': false}),
      saved: (login: '01012345678', password: 'secret12'),
      accepted: {'Bearer fresh'},
    );
    final response = await dio.get<Map<String, dynamic>>('/a');
    expect(response.data!['path'], '/a');
    expect(refreshes, 1);
    expect(relogins, 1);
    expect(expirations, 0);
    expect(adapter.sent[AuthApi.loginPath], {
      'phoneNumber': '01012345678',
      'password': 'secret12',
    });
    expect((await storage.read())?.accessToken, 'fresh');
    expect(await credentials.read(), (
      login: '01012345678',
      password: 'secret12',
    ));
  });

  test(
    'a silent re-login with wrong credentials logs out and clears',
    () async {
      setUpWith(
        () async => (status: 400, body: {'isSuccess': false}),
        saved: (login: '01012345678', password: 'secret12'),
        onLogin: () async => (status: 400, body: 'Invalid credentials'),
      );
      await expectFailure();
      expect(relogins, 1);
      expect(expirations, 1);
      expect(await storage.read(), isNull);
      expect(await credentials.read(), isNull);
    },
  );

  test('a rejected refresh without saved credentials logs out once', () async {
    setUpWith(() async => (status: 400, body: {'isSuccess': false}));
    await Future.wait([expectFailure(), expectFailure()]);
    expect(await storage.read(), isNull);
    expect(relogins, 0);
    expect(expirations, 1);
  });

  test('a missing refresh token logs out without a request', () async {
    setUpWith(
      () async => (status: 200, body: renewed),
      stored: storedValues('old', refreshToken: null),
    );
    await expectFailure();
    expect(refreshes, 0);
    expect(expirations, 1);
  });

  test('an unreachable refresh keeps the session', () async {
    setUpWith(() async => (status: 503, body: 'down'));
    await expectFailure();
    expect((await storage.read())?.accessToken, 'old');
    expect(expirations, 0);
  });

  test('a retry that fails again neither loops nor logs out', () async {
    setUpWith(() async => (status: 200, body: renewed), accepted: {});
    await expectFailure();
    expect(refreshes, 1);
    expect(expirations, 0);
  });

  test('logging out during a refresh is not undone', () async {
    setUpWith(() async {
      await storage.clear();
      return (status: 200, body: renewed);
    });
    await expectFailure();
    expect(await storage.read(), isNull);
    expect(expirations, 0);
  });

  test('a 401 without a session is passed through', () async {
    setUpWith(() async => (status: 200, body: renewed), stored: {});
    await expectFailure();
    expect(refreshes, 0);
    expect(expirations, 0);
  });
}
