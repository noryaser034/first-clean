import 'package:first_clean/features/admin_orders/domain/entities/order_tag.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_tag_model.freezed.dart';
part 'order_tag_model.g.dart';

@freezed
abstract class OrderTagModel with _$OrderTagModel {
  const OrderTagModel._();

  const factory OrderTagModel({
    required int tagID,
    @Default('') String tagCode,
  }) = _OrderTagModel;

  factory OrderTagModel.fromJson(Map<String, dynamic> json) =>
      _$OrderTagModelFromJson(json);

  static List<OrderTagModel> listFromJson(Object? json) => [
    for (final tag in json! as List<dynamic>)
      OrderTagModel.fromJson(tag as Map<String, dynamic>),
  ];

  OrderTag toEntity() => OrderTag(tagID: tagID, tagCode: tagCode);
}
