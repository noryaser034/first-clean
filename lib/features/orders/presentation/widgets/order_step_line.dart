import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:flutter/widgets.dart';

class OrderStepLine extends StatelessWidget {
  const OrderStepLine({
    required this.isVisible,
    required this.isReached,
    super.key,
  });

  final bool isVisible;
  final bool isReached;

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();
    return Container(
      height: OrderDimens.stepLine,
      color: isReached ? AppColors.primary : AppColors.border,
    );
  }
}
