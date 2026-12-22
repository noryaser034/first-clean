import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/quantity_stepper.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/offline_line_summary.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfflineLineCard extends StatelessWidget {
  const OfflineLineCard({required this.line, super.key});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppDimens.s12),
      child: Column(
        spacing: AppDimens.s8,
        children: [
          OfflineLineSummary(line: line),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: QuantityStepper(
              quantity: line.quantity,
              minimum: 0,
              onChanged: (quantity) => context
                  .read<OfflineOrderCubit>()
                  .changeQuantity(line.itemServiceID, quantity),
            ),
          ),
        ],
      ),
    );
  }
}
