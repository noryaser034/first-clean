import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/circle_shape.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:flutter/widgets.dart';

class SuccessMark extends StatelessWidget {
  const SuccessMark({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      alignment: Alignment.center,
      children: [
        CircleShape(
          diameter: OrderDimens.successHalo,
          color: AppColors.primaryLight,
        ),
        CircleShape(
          diameter: OrderDimens.successCircle,
          color: AppColors.primary,
        ),
        SvgIcon(AppAssets.check, size: OrderDimens.successCheck),
      ],
    );
  }
}
