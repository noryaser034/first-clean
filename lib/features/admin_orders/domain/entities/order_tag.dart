import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_tag.freezed.dart';

@freezed
abstract class OrderTag with _$OrderTag {
  const factory OrderTag({required int tagID, required String tagCode}) =
      _OrderTag;
}
