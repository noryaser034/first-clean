import 'package:first_clean/core/utils/phone_number.dart';
import 'package:first_clean/features/addresses/domain/entities/new_address.dart';
import 'package:flutter/widgets.dart';

class AddressControllers {
  final area = TextEditingController();
  final street = TextEditingController();
  final building = TextEditingController();
  final apartment = TextEditingController();
  final phone = TextEditingController();
  final landmark = TextEditingController();

  NewAddress get address => NewAddress(
    area: area.text.trim(),
    streetName: street.text.trim(),
    buildingNumber: building.text.trim(),
    apartmentNumber: apartment.text.trim(),
    phoneNumber: PhoneNumber.toLocal(phone.text)!,
    landmark: landmark.text.trim(),
  );

  void dispose() {
    for (final controller in [
      area,
      street,
      building,
      apartment,
      phone,
      landmark,
    ]) {
      controller.dispose();
    }
  }
}
