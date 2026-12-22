// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartLine {

 int get itemServiceID; String get itemName; String get serviceName; double get price; int get durationDays; int get quantity; bool get isDynamicPrice;
/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartLineCopyWith<CartLine> get copyWith => _$CartLineCopyWithImpl<CartLine>(this as CartLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CartLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartLine&&(identical(other.itemServiceID, _this.itemServiceID) || other.itemServiceID == _this.itemServiceID)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.serviceName, _this.serviceName) || other.serviceName == _this.serviceName)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.durationDays, _this.durationDays) || other.durationDays == _this.durationDays)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.isDynamicPrice, _this.isDynamicPrice) || other.isDynamicPrice == _this.isDynamicPrice));
}


@override
int get hashCode {
  final _this = this as CartLine;
  return Object.hash(runtimeType,_this.itemServiceID,_this.itemName,_this.serviceName,_this.price,_this.durationDays,_this.quantity,_this.isDynamicPrice);
}

@override
String toString() {
  final _this = this as CartLine;
  return 'CartLine(itemServiceID: ${_this.itemServiceID}, itemName: ${_this.itemName}, serviceName: ${_this.serviceName}, price: ${_this.price}, durationDays: ${_this.durationDays}, quantity: ${_this.quantity}, isDynamicPrice: ${_this.isDynamicPrice})';
}


}

/// @nodoc
abstract mixin class $CartLineCopyWith<$Res>  {
  factory $CartLineCopyWith(CartLine value, $Res Function(CartLine) _then) = _$CartLineCopyWithImpl;
@useResult
$Res call({
 int itemServiceID, String itemName, String serviceName, double price, int durationDays, int quantity, bool isDynamicPrice
});




}
/// @nodoc
class _$CartLineCopyWithImpl<$Res>
    implements $CartLineCopyWith<$Res> {
  _$CartLineCopyWithImpl(this._self, this._then);

  final CartLine _self;
  final $Res Function(CartLine) _then;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemServiceID = null,Object? itemName = null,Object? serviceName = null,Object? price = null,Object? durationDays = null,Object? quantity = null,Object? isDynamicPrice = null,}) {
  return _then(CartLine(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CartLine].
extension CartLinePatterns on CartLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartLine value)  $default,){
final _that = this;
switch (_that) {
case _CartLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartLine value)?  $default,){
final _that = this;
switch (_that) {
case _CartLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int itemServiceID,  String itemName,  String serviceName,  double price,  int durationDays,  int quantity,  bool isDynamicPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartLine() when $default != null:
return $default(_that.itemServiceID,_that.itemName,_that.serviceName,_that.price,_that.durationDays,_that.quantity,_that.isDynamicPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int itemServiceID,  String itemName,  String serviceName,  double price,  int durationDays,  int quantity,  bool isDynamicPrice)  $default,) {final _that = this;
switch (_that) {
case _CartLine():
return $default(_that.itemServiceID,_that.itemName,_that.serviceName,_that.price,_that.durationDays,_that.quantity,_that.isDynamicPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int itemServiceID,  String itemName,  String serviceName,  double price,  int durationDays,  int quantity,  bool isDynamicPrice)?  $default,) {final _that = this;
switch (_that) {
case _CartLine() when $default != null:
return $default(_that.itemServiceID,_that.itemName,_that.serviceName,_that.price,_that.durationDays,_that.quantity,_that.isDynamicPrice);case _:
  return null;

}
}

}

/// @nodoc


class _CartLine extends CartLine {
  const _CartLine({required this.itemServiceID, required this.itemName, required this.serviceName, required this.price, required this.durationDays, required this.quantity, this.isDynamicPrice = false}): super._();
  

@override final  int itemServiceID;
@override final  String itemName;
@override final  String serviceName;
@override final  double price;
@override final  int durationDays;
@override final  int quantity;
@override@JsonKey() final  bool isDynamicPrice;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartLineCopyWith<_CartLine> get copyWith => __$CartLineCopyWithImpl<_CartLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartLine&&(identical(other.itemServiceID, itemServiceID) || other.itemServiceID == itemServiceID)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.price, price) || other.price == price)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.isDynamicPrice, isDynamicPrice) || other.isDynamicPrice == isDynamicPrice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemServiceID,itemName,serviceName,price,durationDays,quantity,isDynamicPrice);
}

@override
String toString() {
    return 'CartLine(itemServiceID: $itemServiceID, itemName: $itemName, serviceName: $serviceName, price: $price, durationDays: $durationDays, quantity: $quantity, isDynamicPrice: $isDynamicPrice)';
}


}

/// @nodoc
abstract mixin class _$CartLineCopyWith<$Res> implements $CartLineCopyWith<$Res> {
  factory _$CartLineCopyWith(_CartLine value, $Res Function(_CartLine) _then) = __$CartLineCopyWithImpl;
@override @useResult
$Res call({
 int itemServiceID, String itemName, String serviceName, double price, int durationDays, int quantity, bool isDynamicPrice
});




}
/// @nodoc
class __$CartLineCopyWithImpl<$Res>
    implements _$CartLineCopyWith<$Res> {
  __$CartLineCopyWithImpl(this._self, this._then);

  final _CartLine _self;
  final $Res Function(_CartLine) _then;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemServiceID = null,Object? itemName = null,Object? serviceName = null,Object? price = null,Object? durationDays = null,Object? quantity = null,Object? isDynamicPrice = null,}) {
  return _then(_CartLine(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
