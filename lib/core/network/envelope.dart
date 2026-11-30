import 'package:first_clean/core/error/api_exception.dart';

abstract final class Envelope {
  static Object? accepted(Object? body) {
    if (body case {'isSuccess': false}) {
      throw ApiException(message: body['message']?.toString() ?? '');
    }
    return body;
  }
}
