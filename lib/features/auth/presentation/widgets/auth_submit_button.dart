import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthSubmitButton extends StatelessWidget {
  const AuthSubmitButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isBusy = context.select((AuthCubit cubit) => cubit.state.isBusy);
    return PrimaryButton(label: label, isLoading: isBusy, onPressed: onPressed);
  }
}
