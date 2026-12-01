import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/page_heading.dart';
import 'package:first_clean/core/widgets/primary_button.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_controllers.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_dimens.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_cubit.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/coupon_card.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/coupon_note.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CouponContent extends StatelessWidget {
  const CouponContent({
    required this.controllers,
    required this.onSubmit,
    super.key,
  });

  final CouponControllers controllers;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final isBusy = context.select((CouponFormCubit form) => form.state.isBusy);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.screenPadding,
        0,
        AppDimens.screenPadding,
        AppDimens.s24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PageHeading(
            title: AppStrings.newCoupon,
            subtitle: CouponStrings.subtitle,
          ),
          AbsorbPointer(
            absorbing: isBusy,
            child: CouponCard(controllers: controllers),
          ),
          const SizedBox(height: CouponDimens.noteTop),
          const CouponNote(),
          const SizedBox(height: CouponDimens.buttonTop),
          PrimaryButton(
            label: CouponStrings.create,
            isDense: true,
            isLoading: isBusy,
            onPressed: onSubmit,
          ),
        ],
      ),
    );
  }
}
