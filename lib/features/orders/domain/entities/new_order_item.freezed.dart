// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_order_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewOrderItem {

 int get itemServiceID; int get quantity;
/// Create a copy of NewOrderItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewOrderItemCopyWith<NewOrderItem> get copyWith => _$NewOrderItemCopyWithImpl<NewOrderItem>(this as NewOrderItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NewOrderItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewOrderItem&&(identical(other.itemServiceID, _this.itemServiceID) || other.itemServiceID == _this.itemServiceID)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as NewOrderItem;
  return Object.hash(runtimeType,_this.itemServiceID,_this.quantity);
}

@override
String toString() {
  final _this = this as NewOrderItem;
  return 'NewOrderItem(itemServiceID: ${_this.itemServiceID}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $NewOrderItemCopyWith<$Res>  {
  factory $NewOrderItemCopyWith(NewOrderItem value, $Res Function(NewOrderItem) _then) = _$NewOrderItemCopyWithImpl;
@useResult
$Res call({
 int itemServiceID, int quantity
});




}
/// @nodoc
class _$NewOrderItemCopyWithImpl<$Res>
    implements $NewOrderItemCopyWith<$Res> {
  _$NewOrderItemCopyWithImpl(this._self, this._then);

  final NewOrderItem _self;
  final $Res Function(NewOrderItem) _then;

/// Create a copy of NewOrderItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemServiceID = null,Object? quantity = null,}) {
  return _then(NewOrderItem(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NewOrderItem].
extension NewOrderItemPatterns on NewOrderItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewOrderItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewOrderItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewOrderItem value)  $default,){
final _that = this;
switch (_that) {
case _NewOrderItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewOrderItem value)?  $default,){
final _that = this;
switch (_that) {
case _NewOrderItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int itemServiceID,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewOrderItem() when $default != null:
return $default(_that.itemServiceID,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int itemServiceID,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _NewOrderItem():
return $default(_that.itemServiceID,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int itemServiceID,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _NewOrderItem() when $default != null:
return $default(_that.itemServiceID,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _NewOrderItem implements NewOrderItem {
  const _NewOrderItem({required this.itemServiceID, required this.quantity});
  

@override final  int itemServiceID;
@override final  int quantity;

/// Create a copy of NewOrderItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewOrderItemCopyWith<_NewOrderItem> get copyWith => __$NewOrderItemCopyWithImpl<_NewOrderItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewOrderItem&&(identical(other.itemServiceID, itemServiceID) || other.itemServiceID == itemServiceID)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemServiceID,quantity);
}

@override
String toString() {
    return 'NewOrderItem(itemServiceID: $itemServiceID, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$NewOrderItemCopyWith<$Res> implements $NewOrderItemCopyWith<$Res> {
  factory _$NewOrderItemCopyWith(_NewOrderItem value, $Res Function(_NewOrderItem) _then) = __$NewOrderItemCopyWithImpl;
@override @useResult
$Res call({
 int itemServiceID, int quantity
});




}
/// @nodoc
class __$NewOrderItemCopyWithImpl<$Res>
    implements _$NewOrderItemCopyWith<$Res> {
  __$NewOrderItemCopyWithImpl(this._self, this._then);

  final _NewOrderItem _self;
  final $Res Function(_NewOrderItem) _then;

/// Create a copy of NewOrderItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemServiceID = null,Object? quantity = null,}) {
  return _then(_NewOrderItem(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
