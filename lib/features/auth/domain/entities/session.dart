import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/session/user_role.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'session.freezed.dart';

@freezed
abstract class Session with _$Session {
  const Session._();

  const factory Session({
    required UserRole role,
    required String login,
    String? firstName,
    String? lastName,
  }) = _Session;

  String get contact => AuthApi.contact(login);

  String get displayName {
    final name = [?firstName, ?lastName].join(' ').trim();
    return name.isEmpty ? contact : name;
  }
}
