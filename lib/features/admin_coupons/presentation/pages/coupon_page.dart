import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_cubit.dart';
import 'package:first_clean/features/admin_coupons/presentation/widgets/coupon_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CouponPage extends StatelessWidget {
  const CouponPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CouponFormCubit>(),
      child: const Scaffold(body: SafeArea(bottom: false, child: CouponForm())),
    );
  }
}
