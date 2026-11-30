// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NewAddressModel _$NewAddressModelFromJson(Map<String, dynamic> json) =>
    _NewAddressModel(
      phoneNumber: json['phoneNumber'] as String,
      streetName: json['streetName'] as String,
      area: json['area'] as String,
      buildingNumber: json['buildingNumber'] as String,
      apartmentNumber: json['apartmentNumber'] as String,
      landmark: json['landmark'] as String,
    );

Map<String, dynamic> _$NewAddressModelToJson(_NewAddressModel instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'streetName': instance.streetName,
      'area': instance.area,
      'buildingNumber': instance.buildingNumber,
      'apartmentNumber': instance.apartmentNumber,
      'landmark': instance.landmark,
    };
