import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_change.freezed.dart';

@freezed
abstract class ServiceChange with _$ServiceChange {
  const factory ServiceChange({
    required int itemServiceID,
    required double price,
    required int durationDays,
    required bool isDynamicPrice,
  }) = _ServiceChange;
}
