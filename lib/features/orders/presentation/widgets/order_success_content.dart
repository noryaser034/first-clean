import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_state.dart';
import 'package:first_clean/features/orders/presentation/order_dimens.dart';
import 'package:first_clean/features/orders/presentation/widgets/delivery_note.dart';
import 'package:first_clean/features/orders/presentation/widgets/order_summary_card.dart';
import 'package:first_clean/features/orders/presentation/widgets/success_actions.dart';
import 'package:first_clean/features/orders/presentation/widgets/success_heading.dart';
import 'package:first_clean/features/orders/presentation/widgets/success_mark.dart';
import 'package:flutter/widgets.dart';

class OrderSuccessContent extends StatelessWidget {
  const OrderSuccessContent({
    required this.receipt,
    required this.state,
    super.key,
  });

  final OrderReceipt receipt;
  final OrderDetailsState state;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.screenPadding,
        OrderDimens.successTop,
        AppDimens.screenPadding,
        OrderDimens.successBottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SuccessMark(),
          const SizedBox(height: OrderDimens.successTitleGap),
          const SuccessHeading(),
          const SizedBox(height: OrderDimens.successCardGap),
          OrderSummaryCard(receipt: receipt),
          const SizedBox(height: AppDimens.s16),
          DeliveryNote(state: state),
          SuccessActions(orderId: receipt.orderID),
        ],
      ),
    );
  }
}
