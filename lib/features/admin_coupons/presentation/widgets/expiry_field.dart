import 'package:first_clean/core/config/app_assets.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/core/widgets/svg_icon.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_controllers.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_validators.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_cubit.dart';
import 'package:first_clean/features/admin_coupons/presentation/expiry_choice.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/expiry_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExpiryField extends StatelessWidget {
  const ExpiryField({required this.controllers, super.key});

  final CouponControllers controllers;

  @override
  Widget build(BuildContext context) {
    final expiry = context.select((CouponFormCubit form) => form.state.expiry);
    return AppTextField(
      label: CouponStrings.expiry,
      controller: controllers.expiry,
      readOnly: true,
      onTap: () => _pick(context, expiry),
      validator: (_) => CouponValidators.expiry(expiry),
      trailing: const Center(
        widthFactor: 1,
        child: SvgIcon(AppAssets.calendar, color: AppColors.textMuted),
      ),
    );
  }

  Future<void> _pick(BuildContext context, DateTime? expiry) async {
    final form = context.read<CouponFormCubit>();
    final choice = await showDialog<ExpiryChoice>(
      context: context,
      builder: (_) => ExpiryDialog(selected: expiry),
    );
    if (choice == null || form.isClosed) return;
    form.selectExpiry(choice.day);
    controllers.showExpiry(form.state.expiry);
  }
}
