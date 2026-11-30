import 'package:first_clean/core/widgets/error_state.dart';
import 'package:first_clean/core/widgets/loading_state.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_state.dart';
import 'package:first_clean/features/addresses/presentation/widgets/address_list.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressPicker extends StatelessWidget {
  const AddressPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddressesCubit, AddressesState>(
      builder: (context, state) => switch (state) {
        AddressesLoading() => const LoadingState(),
        AddressesFailed(:final failure) => ErrorState(
          message: failure.message,
          onRetry: context.read<AddressesCubit>().load,
        ),
        final AddressesLoaded loaded => AddressList(state: loaded),
      },
    );
  }
}
