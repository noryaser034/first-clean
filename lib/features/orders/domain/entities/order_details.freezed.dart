// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderDetails {

 OrderReceipt get receipt; String get statusName; List<OrderItem> get items;
/// Create a copy of OrderDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailsCopyWith<OrderDetails> get copyWith => _$OrderDetailsCopyWithImpl<OrderDetails>(this as OrderDetails, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetails&&(identical(other.receipt, _this.receipt) || other.receipt == _this.receipt)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as OrderDetails;
  return Object.hash(runtimeType,_this.receipt,_this.statusName,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as OrderDetails;
  return 'OrderDetails(receipt: ${_this.receipt}, statusName: ${_this.statusName}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $OrderDetailsCopyWith<$Res>  {
  factory $OrderDetailsCopyWith(OrderDetails value, $Res Function(OrderDetails) _then) = _$OrderDetailsCopyWithImpl;
@useResult
$Res call({
 OrderReceipt receipt, String statusName, List<OrderItem> items
});


$OrderReceiptCopyWith<$Res> get receipt;

}
/// @nodoc
class _$OrderDetailsCopyWithImpl<$Res>
    implements $OrderDetailsCopyWith<$Res> {
  _$OrderDetailsCopyWithImpl(this._self, this._then);

  final OrderDetails _self;
  final $Res Function(OrderDetails) _then;

/// Create a copy of OrderDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? receipt = null,Object? statusName = null,Object? items = null,}) {
  return _then(OrderDetails(
receipt: null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as OrderReceipt,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,
  ));
}
/// Create a copy of OrderDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderReceiptCopyWith<$Res> get receipt {
  
  return $OrderReceiptCopyWith<$Res>(_self.receipt, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderDetails].
extension OrderDetailsPatterns on OrderDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDetails value)  $default,){
final _that = this;
switch (_that) {
case _OrderDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDetails value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderReceipt receipt,  String statusName,  List<OrderItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDetails() when $default != null:
return $default(_that.receipt,_that.statusName,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderReceipt receipt,  String statusName,  List<OrderItem> items)  $default,) {final _that = this;
switch (_that) {
case _OrderDetails():
return $default(_that.receipt,_that.statusName,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderReceipt receipt,  String statusName,  List<OrderItem> items)?  $default,) {final _that = this;
switch (_that) {
case _OrderDetails() when $default != null:
return $default(_that.receipt,_that.statusName,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _OrderDetails extends OrderDetails {
  const _OrderDetails({required this.receipt, required this.statusName, required  List<OrderItem> items}): _items = items,super._();
  

@override final  OrderReceipt receipt;
@override final  String statusName;
 final  List<OrderItem> _items;
@override List<OrderItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of OrderDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDetailsCopyWith<_OrderDetails> get copyWith => __$OrderDetailsCopyWithImpl<_OrderDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDetails&&(identical(other.receipt, receipt) || other.receipt == receipt)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,receipt,statusName,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'OrderDetails(receipt: $receipt, statusName: $statusName, items: $items)';
}


}

/// @nodoc
abstract mixin class _$OrderDetailsCopyWith<$Res> implements $OrderDetailsCopyWith<$Res> {
  factory _$OrderDetailsCopyWith(_OrderDetails value, $Res Function(_OrderDetails) _then) = __$OrderDetailsCopyWithImpl;
@override @useResult
$Res call({
 OrderReceipt receipt, String statusName, List<OrderItem> items
});


@override $OrderReceiptCopyWith<$Res> get receipt;

}
/// @nodoc
class __$OrderDetailsCopyWithImpl<$Res>
    implements _$OrderDetailsCopyWith<$Res> {
  __$OrderDetailsCopyWithImpl(this._self, this._then);

  final _OrderDetails _self;
  final $Res Function(_OrderDetails) _then;

/// Create a copy of OrderDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? receipt = null,Object? statusName = null,Object? items = null,}) {
  return _then(_OrderDetails(
receipt: null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as OrderReceipt,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,
  ));
}

/// Create a copy of OrderDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderReceiptCopyWith<$Res> get receipt {
  
  return $OrderReceiptCopyWith<$Res>(_self.receipt, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}

// dart format on
