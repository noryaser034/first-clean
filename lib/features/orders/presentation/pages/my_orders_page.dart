import 'package:first_clean/core/widgets/on_start.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:first_clean/features/orders/presentation/widgets/my_orders_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: OnStart(
          action: (context) => context.read<OrdersCubit>().load(),
          child: const MyOrdersBody(),
        ),
      ),
    );
  }
}
