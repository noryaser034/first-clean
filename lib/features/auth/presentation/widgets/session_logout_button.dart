import 'package:first_clean/core/widgets/logout_button.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SessionLogoutButton extends StatelessWidget {
  const SessionLogoutButton({super.key});

  @override
  Widget build(BuildContext context) =>
      LogoutButton(onPressed: context.read<SessionCubit>().logout);
}
