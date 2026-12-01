import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/navigator_keys.dart';
import 'package:first_clean/core/router/placeholder_page.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/admin_users/presentation/pages/admin_user_page.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

final adminUserRoute = GoRoute(
  path: Routes.personPath,
  parentNavigatorKey: NavigatorKeys.root,
  builder: (_, state) {
    final personId = int.tryParse(
      state.pathParameters[Routes.personIdParam] ?? '',
    );
    return personId == null
        ? const PlaceholderPage(title: AppStrings.pageNotFound)
        : AdminUserPage(key: ValueKey(personId), personId: personId);
  },
);
