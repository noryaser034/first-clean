import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SessionExpiry extends ChangeNotifier {
  String? _expiredPhone;

  void notifyExpired({String? phone}) {
    _expiredPhone = phone;
    notifyListeners();
  }

  String? takeExpiredPhone() {
    final phone = _expiredPhone;
    _expiredPhone = null;
    return phone;
  }
}
