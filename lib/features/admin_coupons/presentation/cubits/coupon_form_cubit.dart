import 'package:first_clean/features/admin_coupons/domain/entities/coupon.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/discount_type.dart';
import 'package:first_clean/features/admin_coupons/domain/usecases/create_coupon.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_form_state.dart';
import 'package:first_clean/features/admin_coupons/presentation/cubits/coupon_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CouponFormCubit extends Cubit<CouponFormState> {
  CouponFormCubit(this._createCoupon) : super(const CouponFormState());

  final CreateCoupon _createCoupon;

  void selectType(DiscountType type) => emit(state.copyWith(type: type));

  void selectExpiry(DateTime? day) => emit(
    state.copyWith(
      expiry: day == null
          ? null
          : DateTime(day.year, day.month, day.day, 23, 59, 59),
    ),
  );

  Future<void> save({
    required String code,
    required double value,
    required int? maxUses,
  }) async {
    if (state.isBusy) return;
    emit(state.copyWith(status: const CouponStatus.saving()));
    final result = await _createCoupon(
      Coupon(
        code: code,
        type: state.type,
        value: value,
        maxUses: maxUses,
        expiry: state.expiry,
      ),
    );
    if (isClosed) return;
    emit(
      result.match(
        (failure) => state.copyWith(status: CouponStatus.failed(failure)),
        (_) => const CouponFormState(status: CouponStatus.saved()),
      ),
    );
  }
}
