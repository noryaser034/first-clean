import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SessionExpiry extends ChangeNotifier {
  void notifyExpired() => notifyListeners();
}
