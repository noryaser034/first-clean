import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/placeholder_page.dart';
import 'package:go_router/go_router.dart';

GoRoute placeholderRoute(
  String path,
  String title, {
  bool fullScreen = false,
  List<RouteBase> routes = const [],
}) => GoRoute(
  path: path,
  parentNavigatorKey: fullScreen ? NavigatorKeys.root : null,
  builder: (_, _) => PlaceholderPage(title: title),
  routes: routes,
);
