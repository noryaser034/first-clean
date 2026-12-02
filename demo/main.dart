import 'package:dio/dio.dart';
import 'package:first_clean/app.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'demo_backend.dart';

void main() {
  if (!kDebugMode) {
    throw UnsupportedError('The demo backend runs only in debug builds.');
  }
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  final backend = DemoBackend();
  getIt<Dio>().httpClientAdapter = backend;
  getIt<Dio>(instanceName: 'bareDio').httpClientAdapter = backend;
  runApp(const FirstCleanApp());
}
