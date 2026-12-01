import 'package:first_clean/core/utils/phone_number.dart';
import 'package:flutter/widgets.dart';

class OfflineOrderControllers {
  final fullName = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();

  String get phoneNumber => PhoneNumber.toLocal(phone.text) ?? '';

  void dispose() {
    fullName.dispose();
    phone.dispose();
    address.dispose();
  }
}
