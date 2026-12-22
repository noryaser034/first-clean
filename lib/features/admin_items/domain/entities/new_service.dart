import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_service.freezed.dart';

@freezed
abstract class NewService with _$NewService {
  const factory NewService({
    required int itemID,
    required String serviceName,
    required double price,
    required int durationDays,
    @Default(false) bool isDynamicPrice,
  }) = _NewService;
}
