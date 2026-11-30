import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_service.freezed.dart';

@freezed
abstract class ItemService with _$ItemService {
  const factory ItemService({
    required int itemServiceID,
    required String serviceName,
    required double price,
    required int durationDays,
  }) = _ItemService;
}
