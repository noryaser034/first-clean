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
}
