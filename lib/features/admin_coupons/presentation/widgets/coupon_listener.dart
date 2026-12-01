import 'package:first_clean/core/widgets/app_snack_bar.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_cubit.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_state.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_status.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CouponListener extends StatelessWidget {
  const CouponListener({required this.onSaved, required this.child, super.key});

  final VoidCallback onSaved;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CouponFormCubit, CouponFormState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) => _onStatus(context, state.status),
      child: child,
    );
  }

  void _onStatus(BuildContext context, CouponStatus status) {
    switch (status) {
      case CouponSaved():
        AppSnackBar.success(context, CouponStrings.created);
        onSaved();
      case CouponFailed(:final failure):
        AppSnackBar.error(context, failure.message);
      case CouponEditing() || CouponSaving():
        break;
    }
  }
}
