import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_card.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_controllers.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_dimens.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/coupon_code_field.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/discount_type_field.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/discount_value_field.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/expiry_field.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/max_uses_field.dart';
import 'package:flutter/widgets.dart';

class CouponCard extends StatelessWidget {
  const CouponCard({required this.controllers, super.key});

  final CouponControllers controllers;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.cardPadding,
        CouponDimens.cardTop,
        AppDimens.cardPadding,
        CouponDimens.cardBottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CouponCodeField(controller: controllers.code),
          const SizedBox(height: CouponDimens.typeTop),
          const DiscountTypeField(),
          const SizedBox(height: CouponDimens.valueTop),
          DiscountValueField(controller: controllers.value),
          const SizedBox(height: CouponDimens.fieldGap),
          MaxUsesField(controller: controllers.maxUses),
          const SizedBox(height: CouponDimens.fieldGap),
          ExpiryField(controllers: controllers),
        ],
      ),
    );
  }
}
