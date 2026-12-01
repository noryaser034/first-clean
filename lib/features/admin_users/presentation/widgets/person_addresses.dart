import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/admin_users/presentation/admin_user_strings.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/person_address_card.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/user_note.dart';
import 'package:flutter/widgets.dart';

class PersonAddresses extends StatelessWidget {
  const PersonAddresses({required this.addresses, super.key});

  final List<Address> addresses;

  @override
  Widget build(BuildContext context) {
    if (addresses.isEmpty) return const UserNote(AdminUserStrings.noAddresses);
    return Column(
      spacing: AppDimens.s10,
      children: [
        for (final address in addresses) PersonAddressCard(address: address),
      ],
    );
  }
}
