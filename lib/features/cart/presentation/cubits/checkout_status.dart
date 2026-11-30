import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkout_status.freezed.dart';

@freezed
sealed class CheckoutStatus with _$CheckoutStatus {
  const factory CheckoutStatus.idle() = CheckoutIdle;
  const factory CheckoutStatus.submitting() = CheckoutSubmitting;
  const factory CheckoutStatus.placed(OrderReceipt receipt) = CheckoutPlaced;
  const factory CheckoutStatus.failed(Failure failure) = CheckoutFailed;
}
