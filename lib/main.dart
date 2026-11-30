import 'package:first_clean/app.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:flutter/widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const FirstCleanApp());
}
