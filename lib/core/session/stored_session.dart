import 'package:freezed_annotation/freezed_annotation.dart';

part 'stored_session.freezed.dart';
part 'stored_session.g.dart';

@Freezed(toStringOverride: false)
abstract class StoredSession with _$StoredSession {
  const factory StoredSession({
    required String accessToken,
    required String login,
    String? refreshToken,
    String? lastName,
    String? email,
  }) = _StoredSession;

  factory StoredSession.fromJson(Map<String, dynamic> json) =>
      _$StoredSessionFromJson(json);
}
