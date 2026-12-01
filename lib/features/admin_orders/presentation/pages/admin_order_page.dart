import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_order_body.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_order_listener.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_source_tag.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrderPage extends StatelessWidget {
  const AdminOrderPage({required this.orderId, super.key});

  final int orderId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AdminOrderCubit>(param1: orderId)..load(),
      child: Scaffold(
        appBar: AppTopBar(
          title: OrderStrings.title(orderId),
          trailing: const OrderSourceTag(),
        ),
        body: const AdminOrderListener(child: AdminOrderBody()),
      ),
    );
  }
}
