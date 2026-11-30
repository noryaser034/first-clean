import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/core/widgets/on_start.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:first_clean/features/profile/presentation/widgets/my_addresses_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyAddressesPage extends StatelessWidget {
  const MyAddressesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(title: ProfileStrings.addresses),
      body: OnStart(
        action: (context) => context.read<AddressesCubit>().loadIfNeeded(),
        child: const MyAddressesBody(),
      ),
    );
  }
}
