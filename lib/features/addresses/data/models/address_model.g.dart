// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddressModel _$AddressModelFromJson(Map<String, dynamic> json) =>
    _AddressModel(
      addressID: (json['addressID'] as num).toInt(),
      phoneNumber: json['phoneNumber'] as String,
      streetName: json['streetName'] as String,
      area: json['area'] as String,
      buildingNumber: json['buildingNumber'] as String,
      apartmentNumber: json['apartmentNumber'] as String,
      landmark: json['landmark'] as String?,
    );

Map<String, dynamic> _$AddressModelToJson(_AddressModel instance) =>
    <String, dynamic>{
      'addressID': instance.addressID,
      'phoneNumber': instance.phoneNumber,
      'streetName': instance.streetName,
      'area': instance.area,
      'buildingNumber': instance.buildingNumber,
      'apartmentNumber': instance.apartmentNumber,
      'landmark': instance.landmark,
    };
