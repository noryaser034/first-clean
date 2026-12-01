import 'package:first_clean/core/widgets/field_label.dart';
import 'package:first_clean/core/widgets/segmented_control.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/discount_type.dart';
import 'package:first_clean/features/admin_coupons/presentation/coupon_strings.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiscountTypeField extends StatelessWidget {
  const DiscountTypeField({super.key});

  static const _labels = [CouponStrings.percentage, CouponStrings.fixed];

  @override
  Widget build(BuildContext context) {
    final form = context.watch<CouponFormCubit>();
    return FieldLabel(
      label: CouponStrings.type,
      child: SegmentedControl(
        isDense: true,
        labels: _labels,
        selectedIndex: form.state.type.index,
        onSelected: (index) => form.selectType(DiscountType.values[index]),
      ),
    );
  }
}
