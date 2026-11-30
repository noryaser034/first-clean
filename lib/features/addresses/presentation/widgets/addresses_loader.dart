import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressesLoader extends StatefulWidget {
  const AddressesLoader({required this.child, super.key});

  final Widget child;

  @override
  State<AddressesLoader> createState() => _AddressesLoaderState();
}

class _AddressesLoaderState extends State<AddressesLoader> {
  @override
  void initState() {
    super.initState();
    context.read<AddressesCubit>().load();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
