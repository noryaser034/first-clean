import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_state.dart';
import 'package:first_clean/features/addresses/presentation/widgets/address_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressList extends StatelessWidget {
  const AddressList({required this.state, super.key});

  final AddressesLoaded state;

  @override
  Widget build(BuildContext context) {
    if (state.addresses.isEmpty) {
      return const EmptyState(
        icon: AppAssets.location,
        title: AddressStrings.emptyTitle,
        message: AddressStrings.emptyMessage,
      );
    }
    return Column(
      spacing: AppDimens.s8,
      children: [
        for (final address in state.addresses)
          AddressCard(
            address: address,
            isSelected: address.addressID == state.selectedId,
            onTap: () =>
                context.read<AddressesCubit>().select(address.addressID),
          ),
      ],
    );
  }
}
