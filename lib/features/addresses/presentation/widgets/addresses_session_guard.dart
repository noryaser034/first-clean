import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressesSessionGuard extends StatelessWidget {
  const AddressesSessionGuard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SessionCubit, SessionState>(
      listenWhen: (_, state) => state is SessionSignedOut,
      listener: (context, _) => context.read<AddressesCubit>().reset(),
      child: child,
    );
  }
}
