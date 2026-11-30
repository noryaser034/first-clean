import 'package:freezed_annotation/freezed_annotation.dart';

part 'address.freezed.dart';

@freezed
abstract class Address with _$Address {
  const factory Address({
    required int addressID,
    required String phoneNumber,
    required String streetName,
    required String area,
    required String buildingNumber,
    required String apartmentNumber,
    @Default('') String landmark,
  }) = _Address;
}
