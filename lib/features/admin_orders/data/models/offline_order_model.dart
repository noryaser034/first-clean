import 'package:first_clean/features/admin_orders/domain/entities/offline_order.dart';
import 'package:first_clean/features/orders/data/models/new_order_item_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_order_model.freezed.dart';
part 'offline_order_model.g.dart';

@freezed
abstract class OfflineOrderModel with _$OfflineOrderModel {
  @JsonSerializable(explicitToJson: true)
  const factory OfflineOrderModel({
    required String fullName,
    required String phoneNumber,
    required String address,
    required List<NewOrderItemModel> items,
  }) = _OfflineOrderModel;

  factory OfflineOrderModel.fromEntity(OfflineOrder order) => OfflineOrderModel(
    fullName: order.fullName,
    phoneNumber: order.phoneNumber,
    address: order.address,
    items: [for (final item in order.items) NewOrderItemModel.fromEntity(item)],
  );

  factory OfflineOrderModel.fromJson(Map<String, dynamic> json) =>
      _$OfflineOrderModelFromJson(json);
}
