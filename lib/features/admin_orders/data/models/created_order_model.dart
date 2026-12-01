import 'package:freezed_annotation/freezed_annotation.dart';

part 'created_order_model.freezed.dart';
part 'created_order_model.g.dart';

@freezed
abstract class CreatedOrderModel with _$CreatedOrderModel {
  const factory CreatedOrderModel({required int orderID}) = _CreatedOrderModel;

  factory CreatedOrderModel.fromJson(Map<String, dynamic> json) =>
      _$CreatedOrderModelFromJson(json);
}
