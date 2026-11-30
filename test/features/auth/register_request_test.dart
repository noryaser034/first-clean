import 'package:dio/dio.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_fixtures.dart';
import '../../support/fake_adapter.dart';

const _body = {
  'firstName': 'محمد',
  'lastName': 'علي',
  'phoneNumber': '01012345678',
  'password': 'secret12',
};

void main() {
  late List<Map<String, Object?>> sent;

  AuthRemoteDataSource build(Reply Function(Map<String, Object?> body) reply) {
    sent = [];
    final adapter = FakeAdapter.responding((RequestOptions request) async {
      sent.add({...request.data as Map<String, Object?>});
      return reply(sent.last);
    });
    return AuthRemoteDataSource(
      DioFactory.create([])..httpClientAdapter = adapter,
    );
  }

  test('sends no role and no email', () async {
    await build((_) => (status: 200, body: {'isSuccess': true}))
        .register(registration);
    expect(sent, [_body]);
  });

  test('sends User only after the server asks for a role', () async {
    final required = {
      'errors': {
        'Role': ['The Role field is required.'],
      },
    };
    await build(
      (body) => body.containsKey('role')
          ? (status: 200, body: {'isSuccess': true})
          : (status: 400, body: required),
    ).register(registration);
    expect(sent, [
      _body,
      {..._body, 'role': 'User'},
    ]);
  });

  test('other rejections are not retried', () async {
    final source = build(
      (_) => (status: 400, body: {'message': 'Phone exists'}),
    );
    final result = await guard(() => source.register(registration));
    expect(
      result.getLeft().toNullable(),
      const Failure.api(serverMessage: 'Phone exists'),
    );
    expect(sent, hasLength(1));
  });

  test('a rejected envelope is a failure', () async {
    final source = build(
      (_) => (status: 200, body: {'isSuccess': false, 'message': 'No'}),
    );
    final result = await guard(() => source.register(registration));
    expect(result.isLeft(), isTrue);
  });
}
