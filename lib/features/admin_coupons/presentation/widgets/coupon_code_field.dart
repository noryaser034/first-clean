import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_validators.dart';
import 'package:flutter/material.dart';

class CouponCodeField extends StatelessWidget {
  const CouponCodeField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: CouponStrings.code,
      controller: controller,
      isLatin: true,
      textInputAction: TextInputAction.next,
      validator: CouponValidators.code,
    );
  }
}
