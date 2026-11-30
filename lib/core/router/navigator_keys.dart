import 'package:flutter/widgets.dart';

abstract final class NavigatorKeys {
  static final root = GlobalKey<NavigatorState>(debugLabel: 'root');
}
