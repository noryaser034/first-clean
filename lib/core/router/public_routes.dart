import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/router/fade_page.dart';
import 'package:first_clean/core/router/placeholder_route.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/features/auth/presentation/pages/login_page.dart';
import 'package:first_clean/features/auth/presentation/pages/register_page.dart';
import 'package:first_clean/features/auth/presentation/pages/splash_page.dart';
import 'package:first_clean/features/kit/presentation/pages/kit_page.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

final publicRoutes = <RouteBase>[
  GoRoute(path: Routes.splash, builder: (_, _) => const SplashPage()),
  GoRoute(
    path: Routes.login,
    pageBuilder: (_, state) => FadePage(state: state, child: const LoginPage()),
  ),
  GoRoute(path: Routes.register, builder: (_, _) => const RegisterPage()),
  placeholderRoute(Routes.orderSuccessPath, AppStrings.orderSuccess),
  if (!kReleaseMode)
    GoRoute(path: Routes.kit, builder: (_, _) => const KitPage()),
];
