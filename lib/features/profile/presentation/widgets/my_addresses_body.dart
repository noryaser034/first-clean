import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/bottom_action.dart';
import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_state.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:first_clean/features/profile/presentation/widgets/saved_addresses.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MyAddressesBody extends StatelessWidget {
  const MyAddressesBody({super.key});

  @override
  Widget build(BuildContext context) {
    final addresses = context.read<AddressesCubit>();
    return BottomAction(
      action: PrimaryButton(
        label: ProfileStrings.addAddress,
        onPressed: () => context.go(Routes.profileNewAddress),
      ),
      child: BlocBuilder<AddressesCubit, AddressesState>(
        builder: (_, state) => switch (state) {
          AddressesLoading() => const LoadingState(),
          AddressesFailed(:final failure) => ErrorState(
            message: failure.message,
            onRetry: addresses.load,
          ),
          AddressesLoaded(addresses: final saved) => SavedAddresses(
            addresses: saved,
          ),
        },
      ),
    );
  }
}
