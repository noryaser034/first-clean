import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/order_progress.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_step_line.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_step_mark.dart';
import 'package:flutter/widgets.dart';

class OrderStepTrack extends StatelessWidget {
  const OrderStepTrack({
    required this.progress,
    required this.index,
    super.key,
  });

  final OrderProgress progress;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: OrderDimens.stepExtent,
      child: Row(
        children: [
          Expanded(
            child: OrderStepLine(
              isVisible: index > 0,
              isReached: progress.isReached(index),
            ),
          ),
          OrderStepMark(kind: progress.kind(index)),
          Expanded(
            child: OrderStepLine(
              isVisible: index < progress.last,
              isReached: progress.isReached(index + 1),
            ),
          ),
        ],
      ),
    );
  }
}
