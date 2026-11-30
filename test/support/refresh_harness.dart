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

import 'fake_adapter.dart';
import 'stored_values.dart';

const renewed = {
  'isSuccess': true,
  'data': {'accessToken': 'new', 'refreshToken': 'refresh-2'},
};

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
