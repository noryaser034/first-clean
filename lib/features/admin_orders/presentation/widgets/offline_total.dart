import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/core/utils/pieces_formatter.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/invoice_row.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfflineTotal extends StatelessWidget {
  const OfflineTotal({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<OfflineOrderCubit>().state;
    if (state.lines.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.s20),
      child: AppCard(
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.cardPadding),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AdminOrderDimens.totalHeight,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppDimens.s4,
            children: [
              InvoiceRow(
                label: OfflineOrderStrings.total(
                  PiecesFormatter.format(state.pieces),
                ),
                value: MoneyFormatter.format(state.estimate),
                labelStyle: AppTextStyles.bodyStrong,
                valueStyle: AppTextStyles.bodyStrong,
              ),
              Text(OfflineOrderStrings.totalNote, style: AppTextStyles.tiny),
            ],
          ),
        ),
      ),
    );
  }
}
