import 'package:first_clean/core/utils/validators.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';

abstract final class AddressValidators {
  static String? area(String? value) =>
      Validators.filled(value, AddressStrings.requiredArea);

  static String? street(String? value) =>
      Validators.filled(value, AddressStrings.requiredStreet);

  static String? building(String? value) =>
      Validators.filled(value, AddressStrings.requiredBuilding);

  static String? apartment(String? value) =>
      Validators.filled(value, AddressStrings.requiredApartment);
}
