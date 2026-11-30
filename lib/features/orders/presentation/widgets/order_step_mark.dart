import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/dot.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/order_step_kind.dart';
import 'package:flutter/widgets.dart';

class OrderStepMark extends StatelessWidget {
  const OrderStepMark({required this.kind, super.key});

  final OrderStepKind kind;

  @override
  Widget build(BuildContext context) => switch (kind) {
    OrderStepKind.done => _circle(
      size: OrderDimens.stepDone,
      color: AppColors.primary,
      child: const SvgIcon(AppAssets.check, size: OrderDimens.stepCheck),
    ),
    OrderStepKind.current => _circle(
      size: OrderDimens.stepExtent,
      border: Border.all(
        color: AppColors.primary,
        width: OrderDimens.stepCurrentBorder,
      ),
      child: const Dot(size: OrderDimens.stepDot, color: AppColors.primary),
    ),
    OrderStepKind.upcoming => _circle(
      size: OrderDimens.stepUpcoming,
      border: Border.all(
        color: AppColors.radioOff,
        width: AppDimens.radioBorderWidth,
      ),
    ),
  };

  Widget _circle({
    required double size,
    Color color = AppColors.surface,
    BoxBorder? border,
    Widget? child,
  }) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
      border: border,
    ),
    child: child,
  );
}
