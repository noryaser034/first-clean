import 'package:json_annotation/json_annotation.dart';

class OptionalId implements JsonConverter<int?, num?> {
  const OptionalId();

  @override
  int? fromJson(num? json) => json == 0 ? null : json?.toInt();

  @override
  num? toJson(int? id) => id;
}
