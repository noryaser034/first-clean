import 'package:first_clean/features/addresses/data/models/address_model.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'person_model.freezed.dart';
part 'person_model.g.dart';

@freezed
abstract class PersonModel with _$PersonModel {
  const PersonModel._();

  const factory PersonModel({
    required int personID,
    String? firstName,
    String? lastName,
    String? email,
    String? role,
    String? phoneNumber,
    @Default(<AddressModel>[]) List<AddressModel> addresses,
  }) = _PersonModel;

  factory PersonModel.fromJson(Map<String, dynamic> json) =>
      _$PersonModelFromJson(json);

  static List<PersonModel> listFromJson(Object? json) => [
    for (final person in json! as List<dynamic>)
      PersonModel.fromJson(person as Map<String, dynamic>),
  ];

  Person toEntity() => Person(
    personID: personID,
    firstName: firstName ?? '',
    lastName: lastName ?? '',
    email: email ?? '',
    role: role ?? '',
    phoneNumber: phoneNumber ?? '',
    addresses: [for (final address in addresses) address.toEntity()],
  );
}
