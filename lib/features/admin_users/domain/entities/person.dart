import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'person.freezed.dart';

@freezed
abstract class Person with _$Person {
  const Person._();

  const factory Person({
    required int personID,
    required String firstName,
    required String lastName,
    required String email,
    required String role,
    required String phoneNumber,
    @Default(<Address>[]) List<Address> addresses,
  }) = _Person;

  String get fullName => '$firstName $lastName'.trim();

  String get phone =>
      phoneNumber.isEmpty ? AuthApi.phoneOf(email) ?? '' : phoneNumber;

  String get publicEmail => AuthApi.phoneOf(email) == null ? email : '';

  String get displayName => fullName.isEmpty ? phone : fullName;

  UserRole? get userRole => UserRole.fromApi(role);
}
