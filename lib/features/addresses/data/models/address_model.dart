import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'address_model.freezed.dart';
part 'address_model.g.dart';

@freezed
abstract class AddressModel with _$AddressModel {
  const AddressModel._();

  const factory AddressModel({
    required int addressID,
    required String phoneNumber,
    required String streetName,
    required String area,
    required String buildingNumber,
    required String apartmentNumber,
    String? landmark,
  }) = _AddressModel;

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  static List<AddressModel> listFromJson(Object? json) => [
    for (final address in json! as List<dynamic>)
      AddressModel.fromJson(address as Map<String, dynamic>),
  ];

  Address toEntity() => Address(
    addressID: addressID,
    phoneNumber: phoneNumber,
    streetName: streetName,
    area: area,
    buildingNumber: buildingNumber,
    apartmentNumber: apartmentNumber,
    landmark: landmark ?? '',
  );
}
