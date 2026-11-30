import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/addresses/presentation/cubits/new_address_cubit.dart';
import 'package:first_clean/features/addresses/presentation/widgets/new_address_form.dart';
import 'package:first_clean/features/addresses/presentation/widgets/new_address_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewAddressPage extends StatelessWidget {
  const NewAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NewAddressCubit>(),
      child: const Scaffold(
        appBar: AppTopBar(title: AppStrings.newAddress),
        body: NewAddressListener(child: NewAddressForm()),
      ),
    );
  }
}
