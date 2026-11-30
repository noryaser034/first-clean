import 'package:first_clean/core/session/user_role.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'session.freezed.dart';

@freezed
abstract class Session with _$Session {
  const factory Session({
    required UserRole role,
    required String phone,
    String? firstName,
  }) = _Session;
}
