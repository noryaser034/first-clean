// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_receipt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderReceipt {

 int get orderID; double get subTotal; double get discountAmount; double get totalAmount;
/// Create a copy of OrderReceipt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderReceiptCopyWith<OrderReceipt> get copyWith => _$OrderReceiptCopyWithImpl<OrderReceipt>(this as OrderReceipt, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderReceipt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderReceipt&&(identical(other.orderID, _this.orderID) || other.orderID == _this.orderID)&&(identical(other.subTotal, _this.subTotal) || other.subTotal == _this.subTotal)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount));
}


@override
int get hashCode {
  final _this = this as OrderReceipt;
  return Object.hash(runtimeType,_this.orderID,_this.subTotal,_this.discountAmount,_this.totalAmount);
}

@override
String toString() {
  final _this = this as OrderReceipt;
  return 'OrderReceipt(orderID: ${_this.orderID}, subTotal: ${_this.subTotal}, discountAmount: ${_this.discountAmount}, totalAmount: ${_this.totalAmount})';
}


}

/// @nodoc
abstract mixin class $OrderReceiptCopyWith<$Res>  {
  factory $OrderReceiptCopyWith(OrderReceipt value, $Res Function(OrderReceipt) _then) = _$OrderReceiptCopyWithImpl;
@useResult
$Res call({
 int orderID, double subTotal, double discountAmount, double totalAmount
});




}
/// @nodoc
class _$OrderReceiptCopyWithImpl<$Res>
    implements $OrderReceiptCopyWith<$Res> {
  _$OrderReceiptCopyWithImpl(this._self, this._then);

  final OrderReceipt _self;
  final $Res Function(OrderReceipt) _then;

/// Create a copy of OrderReceipt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderID = null,Object? subTotal = null,Object? discountAmount = null,Object? totalAmount = null,}) {
  return _then(OrderReceipt(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderReceipt].
extension OrderReceiptPatterns on OrderReceipt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderReceipt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderReceipt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderReceipt value)  $default,){
final _that = this;
switch (_that) {
case _OrderReceipt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderReceipt value)?  $default,){
final _that = this;
switch (_that) {
case _OrderReceipt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderID,  double subTotal,  double discountAmount,  double totalAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderReceipt() when $default != null:
return $default(_that.orderID,_that.subTotal,_that.discountAmount,_that.totalAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderID,  double subTotal,  double discountAmount,  double totalAmount)  $default,) {final _that = this;
switch (_that) {
case _OrderReceipt():
return $default(_that.orderID,_that.subTotal,_that.discountAmount,_that.totalAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderID,  double subTotal,  double discountAmount,  double totalAmount)?  $default,) {final _that = this;
switch (_that) {
case _OrderReceipt() when $default != null:
return $default(_that.orderID,_that.subTotal,_that.discountAmount,_that.totalAmount);case _:
  return null;

}
}

}

/// @nodoc


class _OrderReceipt implements OrderReceipt {
  const _OrderReceipt({required this.orderID, required this.subTotal, required this.discountAmount, required this.totalAmount});
  

@override final  int orderID;
@override final  double subTotal;
@override final  double discountAmount;
@override final  double totalAmount;

/// Create a copy of OrderReceipt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderReceiptCopyWith<_OrderReceipt> get copyWith => __$OrderReceiptCopyWithImpl<_OrderReceipt>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderReceipt&&(identical(other.orderID, orderID) || other.orderID == orderID)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,orderID,subTotal,discountAmount,totalAmount);
}

@override
String toString() {
    return 'OrderReceipt(orderID: $orderID, subTotal: $subTotal, discountAmount: $discountAmount, totalAmount: $totalAmount)';
}


}

/// @nodoc
abstract mixin class _$OrderReceiptCopyWith<$Res> implements $OrderReceiptCopyWith<$Res> {
  factory _$OrderReceiptCopyWith(_OrderReceipt value, $Res Function(_OrderReceipt) _then) = __$OrderReceiptCopyWithImpl;
@override @useResult
$Res call({
 int orderID, double subTotal, double discountAmount, double totalAmount
});




}
/// @nodoc
class __$OrderReceiptCopyWithImpl<$Res>
    implements _$OrderReceiptCopyWith<$Res> {
  __$OrderReceiptCopyWithImpl(this._self, this._then);

  final _OrderReceipt _self;
  final $Res Function(_OrderReceipt) _then;

/// Create a copy of OrderReceipt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderID = null,Object? subTotal = null,Object? discountAmount = null,Object? totalAmount = null,}) {
  return _then(_OrderReceipt(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
