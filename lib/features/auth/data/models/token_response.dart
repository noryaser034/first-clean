import 'package:freezed_annotation/freezed_annotation.dart';

part 'token_response.freezed.dart';
part 'token_response.g.dart';

@Freezed(toStringOverride: false)
abstract class TokenResponse with _$TokenResponse {
  const factory TokenResponse({required String accessToken}) = _TokenResponse;

  factory TokenResponse.fromJson(Map<String, dynamic> json) =>
      _$TokenResponseFromJson(json);

  factory TokenResponse.fromBody(Object? body) => switch (body) {
    {'data': final Map<String, dynamic> data} => TokenResponse.fromJson(data),
    final Map<String, dynamic> tokens => TokenResponse.fromJson(tokens),
    _ => throw const FormatException(),
  };
}
