import 'package:first_clean/features/admin_items/domain/entities/new_service.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_service_model.freezed.dart';
part 'new_service_model.g.dart';

@freezed
abstract class NewServiceModel with _$NewServiceModel {
  const factory NewServiceModel({
    required int itemID,
    required String serviceName,
    required double price,
    required int durationDays,
    @Default(false) bool isDynamicPrice,
  }) = _NewServiceModel;

  factory NewServiceModel.fromEntity(NewService service) => NewServiceModel(
    itemID: service.itemID,
    serviceName: service.serviceName,
    price: service.price,
    durationDays: service.durationDays,
    isDynamicPrice: service.isDynamicPrice,
  );

  factory NewServiceModel.fromJson(Map<String, dynamic> json) =>
      _$NewServiceModelFromJson(json);
}
