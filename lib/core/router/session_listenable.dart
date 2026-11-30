import 'dart:async';

import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:flutter/foundation.dart';

class SessionListenable extends ChangeNotifier {
  SessionListenable(SessionCubit cubit) {
    _subscription = cubit.stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<void> _subscription;

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}
