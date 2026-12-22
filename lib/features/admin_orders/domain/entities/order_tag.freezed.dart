// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_tag.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderTag {

 int get tagID; String get tagCode;
/// Create a copy of OrderTag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderTagCopyWith<OrderTag> get copyWith => _$OrderTagCopyWithImpl<OrderTag>(this as OrderTag, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderTag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderTag&&(identical(other.tagID, _this.tagID) || other.tagID == _this.tagID)&&(identical(other.tagCode, _this.tagCode) || other.tagCode == _this.tagCode));
}


@override
int get hashCode {
  final _this = this as OrderTag;
  return Object.hash(runtimeType,_this.tagID,_this.tagCode);
}

@override
String toString() {
  final _this = this as OrderTag;
  return 'OrderTag(tagID: ${_this.tagID}, tagCode: ${_this.tagCode})';
}


}

/// @nodoc
abstract mixin class $OrderTagCopyWith<$Res>  {
  factory $OrderTagCopyWith(OrderTag value, $Res Function(OrderTag) _then) = _$OrderTagCopyWithImpl;
@useResult
$Res call({
 int tagID, String tagCode
});




}
/// @nodoc
class _$OrderTagCopyWithImpl<$Res>
    implements $OrderTagCopyWith<$Res> {
  _$OrderTagCopyWithImpl(this._self, this._then);

  final OrderTag _self;
  final $Res Function(OrderTag) _then;

/// Create a copy of OrderTag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tagID = null,Object? tagCode = null,}) {
  return _then(OrderTag(
tagID: null == tagID ? _self.tagID : tagID // ignore: cast_nullable_to_non_nullable
as int,tagCode: null == tagCode ? _self.tagCode : tagCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderTag].
extension OrderTagPatterns on OrderTag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderTag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderTag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderTag value)  $default,){
final _that = this;
switch (_that) {
case _OrderTag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderTag value)?  $default,){
final _that = this;
switch (_that) {
case _OrderTag() when $default != null:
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
case _OrderTag() when $default != null:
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
case _OrderTag():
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
case _OrderTag() when $default != null:
return $default(_that.tagID,_that.tagCode);case _:
  return null;

}
}

}

/// @nodoc


class _OrderTag implements OrderTag {
  const _OrderTag({required this.tagID, required this.tagCode});
  

@override final  int tagID;
@override final  String tagCode;

/// Create a copy of OrderTag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTagCopyWith<_OrderTag> get copyWith => __$OrderTagCopyWithImpl<_OrderTag>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTag&&(identical(other.tagID, tagID) || other.tagID == tagID)&&(identical(other.tagCode, tagCode) || other.tagCode == tagCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tagID,tagCode);
}

@override
String toString() {
    return 'OrderTag(tagID: $tagID, tagCode: $tagCode)';
}


}

/// @nodoc
abstract mixin class _$OrderTagCopyWith<$Res> implements $OrderTagCopyWith<$Res> {
  factory _$OrderTagCopyWith(_OrderTag value, $Res Function(_OrderTag) _then) = __$OrderTagCopyWithImpl;
@override @useResult
$Res call({
 int tagID, String tagCode
});




}
/// @nodoc
class __$OrderTagCopyWithImpl<$Res>
    implements _$OrderTagCopyWith<$Res> {
  __$OrderTagCopyWithImpl(this._self, this._then);

  final _OrderTag _self;
  final $Res Function(_OrderTag) _then;

/// Create a copy of OrderTag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tagID = null,Object? tagCode = null,}) {
  return _then(_OrderTag(
tagID: null == tagID ? _self.tagID : tagID // ignore: cast_nullable_to_non_nullable
as int,tagCode: null == tagCode ? _self.tagCode : tagCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
