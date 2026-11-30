import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/addresses/presentation/cubits/new_address_cubit.dart';
import 'package:first_clean/features/addresses/presentation/cubits/new_address_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class NewAddressListener extends StatelessWidget {
  const NewAddressListener({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<NewAddressCubit, NewAddressState>(
      listener: _onState,
      child: child,
    );
  }

  void _onState(BuildContext context, NewAddressState state) {
    switch (state) {
      case NewAddressSaved():
        context.read<AddressesCubit>().loadNewest();
        context.pop();
      case NewAddressFailed(:final failure):
        AppSnackBar.error(context, failure.message);
      case NewAddressIdle() || NewAddressSaving():
        break;
    }
  }
}
