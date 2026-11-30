import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:first_clean/features/auth/presentation/widgets/splash_animator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.read<SessionCubit>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SplashAnimator(
          onStarted: (intro) => session.restore(holdUntil: intro),
        ),
      ),
    );
  }
}
