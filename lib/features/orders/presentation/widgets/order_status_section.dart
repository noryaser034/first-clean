import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_status_card.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_stepper.dart';
import 'package:flutter/widgets.dart';

class OrderStatusSection extends StatelessWidget {
  const OrderStatusSection({required this.statusName, super.key});

  final String statusName;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.screenPadding,
          ),
          child: OrderStatusCard(statusName: statusName),
        ),
        const SizedBox(height: OrderDimens.stepperTop),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: OrderDimens.stepperPadding,
          ),
          child: OrderStepper(statusName: statusName),
        ),
      ],
    );
  }
}
