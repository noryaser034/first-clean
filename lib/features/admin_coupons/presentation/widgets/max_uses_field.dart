import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_validators.dart';
import 'package:flutter/material.dart';

class MaxUsesField extends StatelessWidget {
  const MaxUsesField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: CouponStrings.maxUses,
      controller: controller,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      validator: CouponValidators.maxUses,
    );
  }
}
