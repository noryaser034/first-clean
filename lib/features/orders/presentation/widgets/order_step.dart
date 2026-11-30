import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/orders/presentation/order_progress.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_step_track.dart';
import 'package:flutter/widgets.dart';

class OrderStep extends StatelessWidget {
  const OrderStep({required this.progress, required this.index, super.key});

  final OrderProgress progress;
  final int index;

  @override
  Widget build(BuildContext context) {
    final isReached = progress.isReached(index);
    return Column(
      spacing: AppDimens.s8,
      children: [
        OrderStepTrack(progress: progress, index: index),
        Text(
          progress.label(index),
          textAlign: TextAlign.center,
          style: isReached ? AppTextStyles.tinyStrong : AppTextStyles.tiny,
        ),
      ],
    );
  }
}
