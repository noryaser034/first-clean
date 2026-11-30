import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:first_clean/core/network/auth_interceptor.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/core/network/unauthorized_interceptor.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/core/session/token_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _RejectingAdapter implements HttpClientAdapter {
  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = options;
    return ResponseBody.fromString(
      jsonEncode({'message': 'Invalid user token'}),
      401,
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late int expirations;
  late TokenStorage storage;
  late _RejectingAdapter adapter;
  late Dio dio;

  void setUpWith(Map<String, String> values) {
    FlutterSecureStorage.setMockInitialValues(values);
    expirations = 0;
    storage = const TokenStorage(FlutterSecureStorage());
    adapter = _RejectingAdapter();
    final expiry = SessionExpiry()..addListener(() => expirations++);
    dio = DioFactory.create([
      AuthInterceptor(storage),
      UnauthorizedInterceptor(storage, expiry),
    ])..httpClientAdapter = adapter;
  }

  test('401 with a stored token clears it and expires the session', () async {
    setUpWith({'access_token': 'abc'});
    await expectLater(dio.get<void>('/x'), throwsA(isA<DioException>()));
    expect(adapter.lastRequest?.headers['Authorization'], 'Bearer abc');
    expect(await storage.read(), isNull);
    expect(expirations, 1);
  });

  test('401 without a token leaves the session alone', () async {
    setUpWith({});
    await expectLater(dio.get<void>('/x'), throwsA(isA<DioException>()));
    expect(expirations, 0);
  });
}
