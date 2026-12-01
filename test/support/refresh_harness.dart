import 'package:dio/dio.dart';
import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/network/auth_interceptor.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/core/network/refresh_interceptor.dart';
import 'package:first_clean/core/network/session_refresher.dart';
import 'package:first_clean/core/session/credential_store.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_adapter.dart';
import 'stored_values.dart';

const renewed = {
  'isSuccess': true,
  'data': {'accessToken': 'new', 'refreshToken': 'refresh-2'},
};

const relogged = {
  'isSuccess': true,
  'data': {
    'accessToken': 'fresh',
    'refreshToken': 'refresh-3',
    'role': 'Admin',
  },
};

late int expirations;
late int refreshes;
late int relogins;
late SessionStorage storage;
late CredentialStore credentials;
late FakeAdapter adapter;
late Dio dio;

void setUpWith(
  Future<Reply> Function() onRefresh, {
  Map<String, String>? stored,
  Set<String> accepted = const {'Bearer new'},
  Future<Reply> Function()? onLogin,
  StoredCredentials? saved,
}) {
  FlutterSecureStorage.setMockInitialValues({
    ...stored ?? storedValues('old'),
    if (saved != null) ...{
      'credential_login': saved.login,
      'credential_password': saved.password,
    },
  });
  storage = const SessionStorage(FlutterSecureStorage());
  credentials = const CredentialStore(FlutterSecureStorage());
  expirations = 0;
  refreshes = 0;
  relogins = 0;
  adapter = FakeAdapter.responding((request) async {
    if (request.path == AuthApi.refreshPath) {
      refreshes++;
      return onRefresh();
    }
    if (request.path == AuthApi.loginPath) {
      relogins++;
      return onLogin?.call() ?? (status: 200, body: relogged);
    }
    final isAccepted = accepted.contains(request.headers['Authorization']);
    return (status: isAccepted ? 200 : 401, body: {'path': request.path});
  });
  final bare = DioFactory.create([])..httpClientAdapter = adapter;
  final expiry = SessionExpiry()..addListener(() => expirations++);
  final refresher = SessionRefresher(bare, storage, expiry, credentials);
  dio = DioFactory.create([
    AuthInterceptor(storage),
    RefreshInterceptor(refresher, bare),
  ])..httpClientAdapter = adapter;
}

Future<void> expectFailure() =>
    expectLater(dio.get<Object?>('/a'), throwsA(isA<DioException>()));
