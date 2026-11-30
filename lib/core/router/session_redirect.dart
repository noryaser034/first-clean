import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_state.dart';

abstract final class SessionRedirect {
  static const _guestRoutes = {Routes.login, Routes.register};

  static String? resolve(SessionState state, String location) {
    if (location == Routes.kit) return null;
    final target = switch (state) {
      SessionUnknown() => Routes.splash,
      SessionSignedOut() =>
        _guestRoutes.contains(location) ? location : Routes.login,
      SessionSignedIn(:final session) => _signedIn(session, location),
    };
    return target == location ? null : target;
  }

  static String _signedIn(Session session, String location) {
    final isAdminLocation =
        location == Routes.adminRoot ||
        location.startsWith('${Routes.adminRoot}/');
    final isEntry =
        location == Routes.root ||
        location == Routes.adminRoot ||
        location == Routes.splash ||
        _guestRoutes.contains(location);
    final isAllowed = isAdminLocation == session.role.isAdmin;
    return isAllowed && !isEntry ? location : _landing(session);
  }

  static String _landing(Session session) =>
      session.role.isAdmin ? Routes.adminOrders : Routes.home;
}
