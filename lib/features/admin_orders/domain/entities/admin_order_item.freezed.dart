// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrderItem {

 OrderItem get item; String? get tagCode;
/// Create a copy of AdminOrderItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderItemCopyWith<AdminOrderItem> get copyWith => _$AdminOrderItemCopyWithImpl<AdminOrderItem>(this as AdminOrderItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminOrderItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderItem&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.tagCode, _this.tagCode) || other.tagCode == _this.tagCode));
}


@override
int get hashCode {
  final _this = this as AdminOrderItem;
  return Object.hash(runtimeType,_this.item,_this.tagCode);
}

@override
String toString() {
  final _this = this as AdminOrderItem;
  return 'AdminOrderItem(item: ${_this.item}, tagCode: ${_this.tagCode})';
}


}

/// @nodoc
abstract mixin class $AdminOrderItemCopyWith<$Res>  {
  factory $AdminOrderItemCopyWith(AdminOrderItem value, $Res Function(AdminOrderItem) _then) = _$AdminOrderItemCopyWithImpl;
@useResult
$Res call({
 OrderItem item, String? tagCode
});


$OrderItemCopyWith<$Res> get item;

}
/// @nodoc
class _$AdminOrderItemCopyWithImpl<$Res>
    implements $AdminOrderItemCopyWith<$Res> {
  _$AdminOrderItemCopyWithImpl(this._self, this._then);

  final AdminOrderItem _self;
  final $Res Function(AdminOrderItem) _then;

/// Create a copy of AdminOrderItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? tagCode = freezed,}) {
  return _then(AdminOrderItem(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as OrderItem,tagCode: freezed == tagCode ? _self.tagCode : tagCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AdminOrderItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderItemCopyWith<$Res> get item {
  
  return $OrderItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdminOrderItem].
extension AdminOrderItemPatterns on AdminOrderItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrderItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrderItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrderItem value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrderItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrderItem value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrderItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderItem item,  String? tagCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrderItem() when $default != null:
return $default(_that.item,_that.tagCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderItem item,  String? tagCode)  $default,) {final _that = this;
switch (_that) {
case _AdminOrderItem():
return $default(_that.item,_that.tagCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderItem item,  String? tagCode)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrderItem() when $default != null:
return $default(_that.item,_that.tagCode);case _:
  return null;

}
}

}

/// @nodoc


class _AdminOrderItem extends AdminOrderItem {
  const _AdminOrderItem({required this.item, this.tagCode}): super._();
  

@override final  OrderItem item;
@override final  String? tagCode;

/// Create a copy of AdminOrderItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrderItemCopyWith<_AdminOrderItem> get copyWith => __$AdminOrderItemCopyWithImpl<_AdminOrderItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrderItem&&(identical(other.item, item) || other.item == item)&&(identical(other.tagCode, tagCode) || other.tagCode == tagCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,tagCode);
}

@override
String toString() {
    return 'AdminOrderItem(item: $item, tagCode: $tagCode)';
}


}

/// @nodoc
abstract mixin class _$AdminOrderItemCopyWith<$Res> implements $AdminOrderItemCopyWith<$Res> {
  factory _$AdminOrderItemCopyWith(_AdminOrderItem value, $Res Function(_AdminOrderItem) _then) = __$AdminOrderItemCopyWithImpl;
@override @useResult
$Res call({
 OrderItem item, String? tagCode
});


@override $OrderItemCopyWith<$Res> get item;

}
/// @nodoc
class __$AdminOrderItemCopyWithImpl<$Res>
    implements _$AdminOrderItemCopyWith<$Res> {
  __$AdminOrderItemCopyWithImpl(this._self, this._then);

  final _AdminOrderItem _self;
  final $Res Function(_AdminOrderItem) _then;

/// Create a copy of AdminOrderItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? tagCode = freezed,}) {
  return _then(_AdminOrderItem(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as OrderItem,tagCode: freezed == tagCode ? _self.tagCode : tagCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AdminOrderItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderItemCopyWith<$Res> get item {
  
  return $OrderItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

// dart format on
