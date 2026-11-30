import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/menu_group.dart';
import 'package:first_clean/core/widgets/menu_row.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_state.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AccountMenu extends StatelessWidget {
  const AccountMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return MenuGroup(
      title: ProfileStrings.account,
      rows: [
        const MenuRow(
          icon: Icons.person_outline_rounded,
          title: ProfileStrings.personalInfo,
        ),
        MenuRow(
          icon: Icons.location_on_outlined,
          title: ProfileStrings.addresses,
          value: _count(context.watch<AddressesCubit>().state),
          onTap: () => context.go(Routes.profileAddresses),
        ),
        const MenuRow(
          icon: Icons.lock_outline_rounded,
          title: ProfileStrings.changePassword,
        ),
      ],
    );
  }

  String? _count(AddressesState state) => switch (state) {
    AddressesLoaded(:final addresses) => '${addresses.length}',
    _ => null,
  };
}
