import 'package:first_clean/features/orders/presentation/order_progress.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_step.dart';
import 'package:flutter/widgets.dart';

class OrderStepper extends StatelessWidget {
  const OrderStepper({required this.statusName, super.key});

  final String statusName;

  @override
  Widget build(BuildContext context) {
    final progress = OrderProgress(statusName);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < progress.length; index++)
          Expanded(
            child: OrderStep(progress: progress, index: index),
          ),
      ],
    );
  }
}
