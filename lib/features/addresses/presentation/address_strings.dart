import 'package:first_clean/features/addresses/domain/entities/address.dart';

abstract final class AddressStrings {
  static const _separator = ' · ';
  static const _building = 'عمارة';
  static const _apartment = 'شقة';

  static const area = 'المنطقة';
  static const street = 'اسم الشارع';
  static const buildingNumber = 'رقم العمارة';
  static const apartmentNumber = 'رقم الشقة';
  static const phone = 'رقم الموبايل';
  static const landmark = 'علامة مميزة (اختياري)';
  static const save = 'حفظ العنوان';

  static const requiredArea = 'اكتب المنطقة';
  static const requiredStreet = 'اكتب اسم الشارع';
  static const requiredBuilding = 'اكتب رقم العمارة';
  static const requiredApartment = 'اكتب رقم الشقة';

  static const emptyTitle = 'مفيش عناوين لسه';
  static const emptyMessage = 'ضيف عنوان جديد علشان نوصّلك طلبك';

  static String title(Address address) =>
      [address.area, address.streetName].join(_separator);

  static String building(Address address) => [
    '$_building ${address.buildingNumber}',
    '$_apartment ${address.apartmentNumber}',
  ].join(_separator);

  static String details(Address address) => [
    building(address),
    if (address.landmark.isNotEmpty) address.landmark,
  ].join(_separator);
}
