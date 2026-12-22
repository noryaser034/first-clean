// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_tag_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderTagModel {

 int get tagID; String get tagCode;
/// Create a copy of OrderTagModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTagModelCopyWith<OrderTagModel> get copyWith => _$OrderTagModelCopyWithImpl<OrderTagModel>(this as OrderTagModel, _$identity);

  /// Serializes this OrderTagModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderTagModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTagModel&&(identical(other.tagID, _this.tagID) || other.tagID == _this.tagID)&&(identical(other.tagCode, _this.tagCode) || other.tagCode == _this.tagCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderTagModel;
  return Object.hash(runtimeType,_this.tagID,_this.tagCode);
}

@override
String toString() {
  final _this = this as OrderTagModel;
  return 'OrderTagModel(tagID: ${_this.tagID}, tagCode: ${_this.tagCode})';
}


}

/// @nodoc
abstract mixin class $OrderTagModelCopyWith<$Res>  {
  factory $OrderTagModelCopyWith(OrderTagModel value, $Res Function(OrderTagModel) _then) = _$OrderTagModelCopyWithImpl;
@useResult
$Res call({
 int tagID, String tagCode
});




}
/// @nodoc
class _$OrderTagModelCopyWithImpl<$Res>
    implements $OrderTagModelCopyWith<$Res> {
  _$OrderTagModelCopyWithImpl(this._self, this._then);

  final OrderTagModel _self;
  final $Res Function(OrderTagModel) _then;

/// Create a copy of OrderTagModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tagID = null,Object? tagCode = null,}) {
  return _then(OrderTagModel(
tagID: null == tagID ? _self.tagID : tagID // ignore: cast_nullable_to_non_nullable
as int,tagCode: null == tagCode ? _self.tagCode : tagCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderTagModel].
extension OrderTagModelPatterns on OrderTagModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderTagModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderTagModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderTagModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderTagModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderTagModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderTagModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tagID,  String tagCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderTagModel() when $default != null:
return $default(_that.tagID,_that.tagCode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tagID,  String tagCode)  $default,) {final _that = this;
switch (_that) {
case _OrderTagModel():
return $default(_that.tagID,_that.tagCode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tagID,  String tagCode)?  $default,) {final _that = this;
switch (_that) {
case _OrderTagModel() when $default != null:
return $default(_that.tagID,_that.tagCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderTagModel extends OrderTagModel {
  const _OrderTagModel({required this.tagID, this.tagCode = ''}): super._();
  factory _OrderTagModel.fromJson(Map<String, dynamic> json) => _$OrderTagModelFromJson(json);

@override final  int tagID;
@override@JsonKey() final  String tagCode;

/// Create a copy of OrderTagModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTagModelCopyWith<_OrderTagModel> get copyWith => __$OrderTagModelCopyWithImpl<_OrderTagModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderTagModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTagModel&&(identical(other.tagID, tagID) || other.tagID == tagID)&&(identical(other.tagCode, tagCode) || other.tagCode == tagCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tagID,tagCode);
}

@override
String toString() {
    return 'OrderTagModel(tagID: $tagID, tagCode: $tagCode)';
}


}

/// @nodoc
abstract mixin class _$OrderTagModelCopyWith<$Res> implements $OrderTagModelCopyWith<$Res> {
  factory _$OrderTagModelCopyWith(_OrderTagModel value, $Res Function(_OrderTagModel) _then) = __$OrderTagModelCopyWithImpl;
@override @useResult
$Res call({
 int tagID, String tagCode
});




}
/// @nodoc
class __$OrderTagModelCopyWithImpl<$Res>
    implements _$OrderTagModelCopyWith<$Res> {
  __$OrderTagModelCopyWithImpl(this._self, this._then);

  final _OrderTagModel _self;
  final $Res Function(_OrderTagModel) _then;

/// Create a copy of OrderTagModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tagID = null,Object? tagCode = null,}) {
  return _then(_OrderTagModel(
tagID: null == tagID ? _self.tagID : tagID // ignore: cast_nullable_to_non_nullable
as int,tagCode: null == tagCode ? _self.tagCode : tagCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
