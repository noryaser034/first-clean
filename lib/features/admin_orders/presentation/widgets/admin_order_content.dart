import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/invoice_card.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_item_list.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/admin_items_header.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_customer.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/order_status_field.dart';
import 'package:flutter/widgets.dart';

class AdminOrderContent extends StatelessWidget {
  const AdminOrderContent({required this.state, super.key});

  final AdminOrderLoaded state;

  @override
  Widget build(BuildContext context) {
    final details = state.sheet.details;
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppDimens.screenPadding,
        AppDimens.s8,
        AppDimens.screenPadding,
        AppDimens.s32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OrderCustomer(details: details),
          const SizedBox(height: AppDimens.s14),
          OrderStatusField(state: state),
          const SizedBox(height: AdminOrderDimens.itemsTop),
          const AdminItemsHeader(),
          const SizedBox(height: AdminOrderDimens.sectionGap),
          AdminItemList(state: state),
          const SizedBox(height: AppDimens.s16),
          InvoiceCard(
            subTotal: details.receipt.subTotal,
            discount: details.receipt.discountAmount,
            total: details.receipt.totalAmount,
          ),
        ],
      ),
    );
  }
}
