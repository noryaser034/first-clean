import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_status.freezed.dart';

@freezed
abstract class OrderStatus with _$OrderStatus {
  const factory OrderStatus({
    required int statusID,
    required String statusName,
  }) = _OrderStatus;
}
