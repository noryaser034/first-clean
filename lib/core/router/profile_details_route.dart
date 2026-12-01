import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/profile/presentation/pages/profile_details_page.dart';
import 'package:go_router/go_router.dart';

GoRoute profileDetailsRoute() => GoRoute(
  path: Routes.profileDetailsPath,
  parentNavigatorKey: NavigatorKeys.root,
  builder: (_, _) => const ProfileDetailsPage(),
);
