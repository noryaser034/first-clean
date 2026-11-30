import 'package:first_clean/features/addresses/domain/entities/new_address.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_address_model.freezed.dart';
part 'new_address_model.g.dart';

@freezed
abstract class NewAddressModel with _$NewAddressModel {
  const factory NewAddressModel({
    required String phoneNumber,
    required String streetName,
    required String area,
    required String buildingNumber,
    required String apartmentNumber,
    required String landmark,
  }) = _NewAddressModel;

  factory NewAddressModel.fromEntity(NewAddress address) => NewAddressModel(
    phoneNumber: address.phoneNumber,
    streetName: address.streetName,
    area: address.area,
    buildingNumber: address.buildingNumber,
    apartmentNumber: address.apartmentNumber,
    landmark: address.landmark,
  );

  factory NewAddressModel.fromJson(Map<String, dynamic> json) =>
      _$NewAddressModelFromJson(json);
}
