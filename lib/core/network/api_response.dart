import 'package:first_clean/core/error/api_exception.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class ApiResponse<T> with _$ApiResponse<T> {
  const ApiResponse._();

  const factory ApiResponse({
    @Default(false) bool isSuccess,
    T? data,
    String? errorCode,
    String? message,
  }) = _ApiResponse<T>;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);

  T get requireData {
    final value = data;
    if (!isSuccess || value == null) {
      throw ApiException(message: message ?? '', code: errorCode);
    }
    return value;
  }
}
