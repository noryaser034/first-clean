// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewOrder {

 int get addressID; String get couponCode; List<NewOrderItem> get items; bool get agreedToDynamicPricing;
/// Create a copy of NewOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewOrderCopyWith<NewOrder> get copyWith => _$NewOrderCopyWithImpl<NewOrder>(this as NewOrder, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NewOrder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewOrder&&(identical(other.addressID, _this.addressID) || other.addressID == _this.addressID)&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.agreedToDynamicPricing, _this.agreedToDynamicPricing) || other.agreedToDynamicPricing == _this.agreedToDynamicPricing));
}


@override
int get hashCode {
  final _this = this as NewOrder;
  return Object.hash(runtimeType,_this.addressID,_this.couponCode,const DeepCollectionEquality().hash(_this.items),_this.agreedToDynamicPricing);
}

@override
String toString() {
  final _this = this as NewOrder;
  return 'NewOrder(addressID: ${_this.addressID}, couponCode: ${_this.couponCode}, items: ${_this.items}, agreedToDynamicPricing: ${_this.agreedToDynamicPricing})';
}


}

/// @nodoc
abstract mixin class $NewOrderCopyWith<$Res>  {
  factory $NewOrderCopyWith(NewOrder value, $Res Function(NewOrder) _then) = _$NewOrderCopyWithImpl;
@useResult
$Res call({
 int addressID, String couponCode, List<NewOrderItem> items, bool agreedToDynamicPricing
});




}
/// @nodoc
class _$NewOrderCopyWithImpl<$Res>
    implements $NewOrderCopyWith<$Res> {
  _$NewOrderCopyWithImpl(this._self, this._then);

  final NewOrder _self;
  final $Res Function(NewOrder) _then;

/// Create a copy of NewOrder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? addressID = null,Object? couponCode = null,Object? items = null,Object? agreedToDynamicPricing = null,}) {
  return _then(NewOrder(
addressID: null == addressID ? _self.addressID : addressID // ignore: cast_nullable_to_non_nullable
as int,couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NewOrderItem>,agreedToDynamicPricing: null == agreedToDynamicPricing ? _self.agreedToDynamicPricing : agreedToDynamicPricing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NewOrder].
extension NewOrderPatterns on NewOrder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewOrder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewOrder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewOrder value)  $default,){
final _that = this;
switch (_that) {
case _NewOrder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewOrder value)?  $default,){
final _that = this;
switch (_that) {
case _NewOrder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int addressID,  String couponCode,  List<NewOrderItem> items,  bool agreedToDynamicPricing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewOrder() when $default != null:
return $default(_that.addressID,_that.couponCode,_that.items,_that.agreedToDynamicPricing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int addressID,  String couponCode,  List<NewOrderItem> items,  bool agreedToDynamicPricing)  $default,) {final _that = this;
switch (_that) {
case _NewOrder():
return $default(_that.addressID,_that.couponCode,_that.items,_that.agreedToDynamicPricing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int addressID,  String couponCode,  List<NewOrderItem> items,  bool agreedToDynamicPricing)?  $default,) {final _that = this;
switch (_that) {
case _NewOrder() when $default != null:
return $default(_that.addressID,_that.couponCode,_that.items,_that.agreedToDynamicPricing);case _:
  return null;

}
}

}

/// @nodoc


class _NewOrder implements NewOrder {
  const _NewOrder({required this.addressID, required this.couponCode, required  List<NewOrderItem> items, this.agreedToDynamicPricing = false}): _items = items;
  

@override final  int addressID;
@override final  String couponCode;
 final  List<NewOrderItem> _items;
@override List<NewOrderItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  bool agreedToDynamicPricing;

/// Create a copy of NewOrder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewOrderCopyWith<_NewOrder> get copyWith => __$NewOrderCopyWithImpl<_NewOrder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewOrder&&(identical(other.addressID, addressID) || other.addressID == addressID)&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.agreedToDynamicPricing, agreedToDynamicPricing) || other.agreedToDynamicPricing == agreedToDynamicPricing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,addressID,couponCode,const DeepCollectionEquality().hash(_items),agreedToDynamicPricing);
}

@override
String toString() {
    return 'NewOrder(addressID: $addressID, couponCode: $couponCode, items: $items, agreedToDynamicPricing: $agreedToDynamicPricing)';
}


}

/// @nodoc
abstract mixin class _$NewOrderCopyWith<$Res> implements $NewOrderCopyWith<$Res> {
  factory _$NewOrderCopyWith(_NewOrder value, $Res Function(_NewOrder) _then) = __$NewOrderCopyWithImpl;
@override @useResult
$Res call({
 int addressID, String couponCode, List<NewOrderItem> items, bool agreedToDynamicPricing
});




}
/// @nodoc
class __$NewOrderCopyWithImpl<$Res>
    implements _$NewOrderCopyWith<$Res> {
  __$NewOrderCopyWithImpl(this._self, this._then);

  final _NewOrder _self;
  final $Res Function(_NewOrder) _then;

/// Create a copy of NewOrder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? addressID = null,Object? couponCode = null,Object? items = null,Object? agreedToDynamicPricing = null,}) {
  return _then(_NewOrder(
addressID: null == addressID ? _self.addressID : addressID // ignore: cast_nullable_to_non_nullable
as int,couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NewOrderItem>,agreedToDynamicPricing: null == agreedToDynamicPricing ? _self.agreedToDynamicPricing : agreedToDynamicPricing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
