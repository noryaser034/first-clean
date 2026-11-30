import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_address.freezed.dart';

@freezed
abstract class NewAddress with _$NewAddress {
  const factory NewAddress({
    required String phoneNumber,
    required String streetName,
    required String area,
    required String buildingNumber,
    required String apartmentNumber,
    @Default('') String landmark,
  }) = _NewAddress;
}
