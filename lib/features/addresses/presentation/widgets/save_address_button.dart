import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/addresses/presentation/cubits/new_address_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SaveAddressButton extends StatelessWidget {
  const SaveAddressButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      label: AddressStrings.save,
      isLoading: context.select((NewAddressCubit cubit) => cubit.state.isBusy),
      onPressed: onPressed,
    );
  }
}
