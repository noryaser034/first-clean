import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/empty_state.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/presentation/address_strings.dart';
import 'package:first_clean/features/profile/presentation/widgets/saved_address_card.dart';
import 'package:flutter/material.dart';

class SavedAddresses extends StatelessWidget {
  const SavedAddresses({required this.addresses, super.key});

  final List<Address> addresses;

  @override
  Widget build(BuildContext context) {
    if (addresses.isEmpty) {
      return const EmptyState(
        icon: AppAssets.location,
        title: AddressStrings.emptyTitle,
        message: AddressStrings.emptyMessage,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.s8),
      child: Column(
        spacing: AppDimens.s8,
        children: [
          for (final address in addresses) SavedAddressCard(address: address),
        ],
      ),
    );
  }
}
