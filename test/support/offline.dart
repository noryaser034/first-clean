import 'package:dio/dio.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'fake_adapter.dart';
import 'fake_token.dart';
import 'stored_values.dart';

FakeAdapter offlineAdapter() => FakeAdapter.responding(
  (request) => throw DioException.connectionError(
    requestOptions: request,
    reason: 'offline',
  ),
);

void configureOffline(String role) {
  configureDependencies();
  getIt<Dio>(instanceName: 'bareDio').httpClientAdapter = offlineAdapter();
  getIt<Dio>().httpClientAdapter = offlineAdapter();
  FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken(role)));
}
