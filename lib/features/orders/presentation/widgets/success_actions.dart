import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/outline_button.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class SuccessActions extends StatelessWidget {
  const SuccessActions({required this.orderId, super.key});

  final int orderId;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppDimens.s10,
      children: [
        PrimaryButton(
          label: OrderStrings.trackOrder,
          onPressed: () => context.go(Routes.order(orderId)),
        ),
        OutlineButton(
          label: OrderStrings.backHome,
          onPressed: () => context.go(Routes.home),
        ),
      ],
    );
  }
}
