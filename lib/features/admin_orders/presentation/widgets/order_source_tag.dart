import 'package:first_clean/core/widgets/source_tag.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderSourceTag extends StatelessWidget {
  const OrderSourceTag({super.key});

  @override
  Widget build(BuildContext context) {
    return switch (context.watch<AdminOrderCubit>().state) {
      AdminOrderLoaded(:final sheet) => SourceTag(
        isOnline: sheet.details.isOnline,
      ),
      _ => const SizedBox.shrink(),
    };
  }
}
