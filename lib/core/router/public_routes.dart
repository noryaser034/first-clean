import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/placeholder_route.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/kit/presentation/pages/kit_page.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

final publicRoutes = <RouteBase>[
  placeholderRoute(Routes.splash, AppStrings.appName),
  placeholderRoute(Routes.login, AppStrings.login),
  placeholderRoute(Routes.register, AppStrings.register),
  placeholderRoute(Routes.orderSuccessPath, AppStrings.orderSuccess),
  if (!kReleaseMode)
    GoRoute(path: Routes.kit, builder: (_, _) => const KitPage()),
];
