import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/theme/app_theme.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

class FirstCleanApp extends StatelessWidget {
  const FirstCleanApp({super.key});

  static const _arabic = Locale('ar');

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<SessionCubit>(),
      child: MaterialApp.router(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        locale: _arabic,
        supportedLocales: const [_arabic],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        routerConfig: getIt<GoRouter>(),
      ),
    );
  }
}
