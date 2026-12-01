import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/discount_type.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_validators.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiscountValueField extends StatelessWidget {
  const DiscountValueField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final type = context.select((CouponFormCubit form) => form.state.type);
    return AppTextField(
      label: switch (type) {
        DiscountType.percentage => CouponStrings.percentageValue,
        DiscountType.fixed => CouponStrings.fixedValue,
      },
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: TextInputAction.next,
      validator: (text) => CouponValidators.value(text, type),
    );
  }
}
