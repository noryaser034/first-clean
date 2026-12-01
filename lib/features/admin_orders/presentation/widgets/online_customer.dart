import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/customer_card.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnlineCustomer extends StatelessWidget {
  const OnlineCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonCubit, PersonState>(
      builder: (context, state) => switch (state) {
        PersonLoading() => const CustomerCard(
          name: AdminOrderStrings.customerLoading,
        ),
        PersonFailed() => CustomerCard(
          name: AdminOrderStrings.customerFailed,
          onTap: context.read<PersonCubit>().load,
        ),
        PersonLoaded(:final person) => CustomerCard(
          name: person.fullName,
          phone: person.phoneNumber,
          address: _address(person.addresses),
        ),
      },
    );
  }

  String _address(List<Address> addresses) => switch (addresses) {
    [] => '',
    [final address] => AdminOrderStrings.address(address),
    _ => AdminOrderStrings.addressesCount(addresses.length),
  };
}
