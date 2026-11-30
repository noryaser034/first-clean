import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/back_redirect.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_cubit.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_success_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({required this.orderId, this.receipt, super.key});

  final int orderId;
  final OrderReceipt? receipt;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OrderDetailsCubit>(param1: orderId)..load(),
      child: BackRedirect(
        location: Routes.home,
        child: Scaffold(
          body: SafeArea(
            bottom: false,
            child: OrderSuccessBody(receipt: receipt),
          ),
        ),
      ),
    );
  }
}
