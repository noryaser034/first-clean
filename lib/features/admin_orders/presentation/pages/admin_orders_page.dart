import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/on_start.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_orders_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrdersPage extends StatelessWidget {
  const AdminOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OrdersFilterCubit>(),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: OnStart(
            action: (context) => context.read<AdminOrdersCubit>().load(),
            child: const AdminOrdersBody(),
          ),
        ),
      ),
    );
  }
}
