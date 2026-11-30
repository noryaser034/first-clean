import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/admin_routes.dart';
import 'package:first_clean/core/router/customer_routes.dart';
import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/placeholder_page.dart';
import 'package:first_clean/core/router/public_routes.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/router/session_listenable.dart';
import 'package:first_clean/core/router/session_redirect.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:go_router/go_router.dart';

abstract final class AppRouter {
  static GoRouter create(SessionCubit session) => GoRouter(
    navigatorKey: NavigatorKeys.root,
    initialLocation: Routes.splash,
    refreshListenable: SessionListenable(session),
    redirect: (_, state) =>
        SessionRedirect.resolve(session.state, state.uri.path),
    routes: [...publicRoutes, customerShellRoute, adminShellRoute],
    errorBuilder: (_, _) =>
        const PlaceholderPage(title: AppStrings.pageNotFound),
  );
}
