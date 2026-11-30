import 'dart:async';

import 'package:dio/dio.dart';
import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/network/auth_interceptor.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/core/network/refresh_interceptor.dart';
import 'package:first_clean/core/network/session_refresher.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_adapter.dart';
import '../../support/stored_values.dart';

const _renewed = {'accessToken': 'new', 'refreshToken': 'refresh-2'};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late int expirations;
  late int refreshes;
  late SessionStorage storage;
  late FakeAdapter adapter;
  late Dio dio;

  void setUpWith(
    Future<Reply> Function() onRefresh, {
    Map<String, String>? stored,
    Set<String> accepted = const {'Bearer new'},
  }) {
    FlutterSecureStorage.setMockInitialValues(stored ?? storedValues('old'));
    storage = const SessionStorage(FlutterSecureStorage());
    expirations = 0;
    refreshes = 0;
    adapter = FakeAdapter.responding((request) async {
      if (request.path == AuthApi.refreshPath) {
        refreshes++;
        return onRefresh();
      }
      final isAccepted = accepted.contains(request.headers['Authorization']);
      return (status: isAccepted ? 200 : 401, body: {'path': request.path});
    });
    final bare = DioFactory.create([])..httpClientAdapter = adapter;
    final expiry = SessionExpiry()..addListener(() => expirations++);
    final refresher = SessionRefresher(bare, storage, expiry);
    dio = DioFactory.create([
      AuthInterceptor(storage),
      RefreshInterceptor(refresher, bare),
    ])..httpClientAdapter = adapter;
  }

  Future<void> expectFailure() =>
      expectLater(dio.get<Object?>('/a'), throwsA(isA<DioException>()));

  test('concurrent 401s share one refresh and are all retried', () async {
    final gate = Completer<Reply>();
    setUpWith(() => gate.future);
    final calls = [
      for (final path in ['/a', '/b', '/c'])
        dio.get<Map<String, dynamic>>(path),
    ];
    await Future<void>.delayed(const Duration(milliseconds: 20));
    gate.complete((status: 200, body: _renewed));
    final responses = await Future.wait(calls);
    expect(responses.map((r) => r.data!['path']), ['/a', '/b', '/c']);
    expect(refreshes, 1);
    expect(expirations, 0);
    expect(adapter.sent[AuthApi.refreshPath], {
      'email': '01012345678',
      'refreshToken': 'refresh-1',
    });
    final stored = await storage.read();
    expect(stored?.accessToken, 'new');
    expect(stored?.refreshToken, 'refresh-2');
  });

  test('a rejected refresh logs out once', () async {
    setUpWith(() async => (status: 400, body: {'isSuccess': false}));
    await Future.wait([expectFailure(), expectFailure()]);
    expect(await storage.read(), isNull);
    expect(expirations, 1);
  });

  test('a missing refresh token logs out without a request', () async {
    setUpWith(
      () async => (status: 200, body: _renewed),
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
    setUpWith(() async => (status: 200, body: _renewed), accepted: {});
    await expectFailure();
    expect(refreshes, 1);
    expect(expirations, 0);
  });

  test('logging out during a refresh is not undone', () async {
    setUpWith(() async {
      await storage.clear();
      return (status: 200, body: _renewed);
    });
    await expectFailure();
    expect(await storage.read(), isNull);
    expect(expirations, 0);
  });

  test('a 401 without a session is passed through', () async {
    setUpWith(() async => (status: 200, body: _renewed), stored: {});
    await expectFailure();
    expect(refreshes, 0);
    expect(expirations, 0);
  });
}
