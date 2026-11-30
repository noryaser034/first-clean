import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/admin_routes.dart';
import 'package:first_clean/core/router/customer_routes.dart';
import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/placeholder_page.dart';
import 'package:first_clean/core/router/public_routes.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:go_router/go_router.dart';

abstract final class AppRouter {
  static GoRouter create(SessionExpiry sessionExpiry) {
    final router = GoRouter(
      navigatorKey: NavigatorKeys.root,
      initialLocation: Routes.splash,
      routes: [...publicRoutes, customerShellRoute, adminShellRoute],
      errorBuilder: (_, _) =>
          const PlaceholderPage(title: AppStrings.pageNotFound),
    );
    sessionExpiry.addListener(() => router.go(Routes.login));
    return router;
  }
}
