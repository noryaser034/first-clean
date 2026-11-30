import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/widgets/app_top_bar.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_cubit.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({required this.orderId, super.key});

  final int orderId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OrderDetailsCubit>(param1: orderId)..load(),
      child: Scaffold(
        appBar: AppTopBar(title: OrderStrings.title(orderId)),
        body: const OrderDetailsBody(),
      ),
    );
  }
}
