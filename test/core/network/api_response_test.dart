import 'package:dio/dio.dart';
import 'package:first_clean/core/error/error_mapper.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/core/network/api_response.dart';
import 'package:flutter_test/flutter_test.dart';

Failure _mapStatus(int status, Object? body) {
  final options = RequestOptions();
  return ErrorMapper.toFailure(
    DioException.badResponse(
      statusCode: status,
      requestOptions: options,
      response: Response(
        requestOptions: options,
        statusCode: status,
        data: body,
      ),
    ),
  );
}

void main() {
  test('parses the success envelope', () {
    final response = ApiResponse<int>.fromJson({
      'isSuccess': true,
      'data': 5,
      'errorCode': null,
      'message': 'ok',
    }, (json) => json! as int);
    expect(response.requireData, 5);
  });

  test('turns a rejected envelope into an api failure', () async {
    final response = ApiResponse<int>.fromJson({
      'message': 'Address not found',
      'data': null,
    }, (json) => json! as int);
    final result = await guard(() async => response.requireData);
    expect(
      result.getLeft().toNullable(),
      const Failure.api(serverMessage: 'Address not found'),
    );
  });

  test('maps http statuses to failures', () {
    expect(_mapStatus(401, null), const Failure.unauthorized());
    expect(_mapStatus(500, {'message': 'x'}), const Failure.server());
    expect(
      _mapStatus(400, {'message': 'Invalid or expired coupon'}),
      const Failure.api(serverMessage: 'Invalid or expired coupon'),
    );
    expect(_mapStatus(404, '<html>'), const Failure.unexpected());
  });
}
