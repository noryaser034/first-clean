import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/features/auth/presentation/auth_messages.dart';
import 'package:first_clean/features/auth/presentation/auth_navigation.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_state.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthListener extends StatelessWidget {
  const AuthListener({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(listener: _onState, child: child);
  }

  void _onState(BuildContext context, AuthState state) {
    switch (state) {
      case AuthAuthenticated(:final session):
        context.read<SessionCubit>().start(session);
      case AuthRegistered(:final isRateLimited):
        AppSnackBar.success(
          context,
          AuthMessages.registered(isRateLimited: isRateLimited),
        );
        context.backToLogin();
      case AuthFailed(:final failure):
        AppSnackBar.error(context, AuthMessages.of(failure));
      case AuthIdle() || AuthSubmitting():
        break;
    }
  }
}
