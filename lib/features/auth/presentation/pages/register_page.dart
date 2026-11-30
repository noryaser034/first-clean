import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/auth/presentation/auth_navigation.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:first_clean/features/auth/presentation/widgets/auth_listener.dart';
import 'package:first_clean/features/auth/presentation/widgets/register_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: Scaffold(
        appBar: AppTopBar(title: '', onBack: context.backToLogin),
        body: const AuthListener(child: RegisterBody()),
      ),
    );
  }
}
