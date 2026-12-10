import 'package:first_clean/features/admin_items/domain/entities/service_change.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_change_model.freezed.dart';
part 'service_change_model.g.dart';

@freezed
abstract class ServiceChangeModel with _$ServiceChangeModel {
  const factory ServiceChangeModel({
    required int itemServiceID,
    required double price,
    required int durationDays,
    required bool isDynamicPrice,
  }) = _ServiceChangeModel;

  factory ServiceChangeModel.fromEntity(ServiceChange change) =>
      ServiceChangeModel(
        itemServiceID: change.itemServiceID,
        price: change.price,
        durationDays: change.durationDays,
        isDynamicPrice: change.isDynamicPrice,
      );

  factory ServiceChangeModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceChangeModelFromJson(json);
}
