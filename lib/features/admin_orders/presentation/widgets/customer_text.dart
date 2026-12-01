import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_dimens.dart';
import 'package:flutter/widgets.dart';

class CustomerText extends StatelessWidget {
  const CustomerText({
    required this.name,
    required this.phone,
    required this.address,
    super.key,
  });

  final String name;
  final String phone;
  final String address;

  @override
  Widget build(BuildContext context) {
    final hasAddress = address.isNotEmpty;
    return Padding(
      padding: EdgeInsets.only(
        top: hasAddress ? AdminOrderDimens.customerTextTop : 0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: AdminOrderDimens.customerTextGap,
        children: [
          Text(name, style: AppTextStyles.bodyStrong),
          if (phone.isNotEmpty)
            Text(
              phone,
              style: AppTextStyles.bodyMeta.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          if (hasAddress) Text(address, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
