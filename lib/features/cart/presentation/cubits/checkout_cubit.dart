import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_state.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_status.dart';
import 'package:first_clean/features/cart/presentation/cubits/coupon_stage.dart';
import 'package:first_clean/features/orders/domain/entities/new_order.dart';
import 'package:first_clean/features/orders/domain/entities/new_order_item.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';
import 'package:first_clean/features/orders/domain/usecases/place_order.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(this._placeOrder) : super(const CheckoutState());

  final PlaceOrder _placeOrder;

  void changeCoupon(String code) =>
      emit(state.copyWith(couponCode: code.trim()));

  void applyCoupon() {
    if (state.hasCoupon) _markCoupon(CouponStage.applied);
  }

  void cancelCoupon() =>
      emit(CheckoutState(agreedToDynamicPricing: state.agreedToDynamicPricing));

  void agreeToDynamicPricing({required bool agreed}) =>
      emit(state.copyWith(agreedToDynamicPricing: agreed));

  Future<void> placeOrder(List<CartLine> lines, int addressId) async {
    if (state.isBusy || !_canPlace(lines)) return;
    if (state.hasCoupon) _markCoupon(CouponStage.applied);
    emit(state.copyWith(status: const CheckoutStatus.submitting()));
    final result = await _placeOrder(_order(lines, addressId));
    if (isClosed) return;
    emit(result.match(_failed, _placed));
  }

  bool _canPlace(List<CartLine> lines) =>
      !_hasDynamic(lines) || state.agreedToDynamicPricing;

  bool _hasDynamic(List<CartLine> lines) =>
      lines.any((line) => line.isDynamicPrice);

  NewOrder _order(List<CartLine> lines, int addressId) => NewOrder(
    addressID: addressId,
    couponCode: state.couponCode,
    agreedToDynamicPricing: _hasDynamic(lines),
    items: [
      for (final line in lines)
        NewOrderItem(
          itemServiceID: line.itemServiceID,
          quantity: line.quantity,
        ),
    ],
  );

  CheckoutState _placed(OrderReceipt receipt) =>
      state.copyWith(status: CheckoutStatus.placed(receipt));

  CheckoutState _failed(Failure failure) => state.copyWith(
    status: CheckoutStatus.failed(failure),
    couponStage: _isCouponRejection(failure)
        ? CouponStage.rejected
        : state.couponStage,
  );

  bool _isCouponRejection(Failure failure) =>
      failure is ApiFailure &&
      failure.serverMessage == OrderErrors.invalidCoupon;

  void _markCoupon(CouponStage stage) =>
      emit(state.copyWith(couponStage: stage));
}
