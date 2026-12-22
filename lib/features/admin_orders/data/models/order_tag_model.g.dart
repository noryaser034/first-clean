// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_tag_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderTagModel _$OrderTagModelFromJson(Map<String, dynamic> json) =>
    _OrderTagModel(
      tagID: (json['tagID'] as num).toInt(),
      tagCode: json['tagCode'] as String? ?? '',
    );

Map<String, dynamic> _$OrderTagModelToJson(_OrderTagModel instance) =>
    <String, dynamic>{'tagID': instance.tagID, 'tagCode': instance.tagCode};
