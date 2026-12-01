import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/core/widgets/initial_avatar.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:first_clean/features/admin_orders/presentation/widgets/customer_text.dart';
import 'package:flutter/widgets.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard({
    required this.name,
    this.phone = '',
    this.address = '',
    this.onTap,
    super.key,
  });

  final String name;
  final String phone;
  final String address;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsetsDirectional.only(
        start: AdminOrderDimens.customerStart,
        end: AppDimens.cardPadding,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: AdminOrderDimens.customerHeight,
        ),
        child: Row(
          children: [
            InitialAvatar(
              name: name,
              size: AdminOrderDimens.customerAvatar,
              style: AppTextStyles.h3,
            ),
            const SizedBox(width: AppDimens.s10),
            Expanded(
              child: CustomerText(name: name, phone: phone, address: address),
            ),
          ],
        ),
      ),
    );
  }
}
