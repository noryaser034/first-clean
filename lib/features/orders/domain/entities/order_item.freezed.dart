// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderItem {

 int get orderItemID; String get itemName; String get serviceName; int get quantity; double get unitPrice; double get subTotal; String get statusName; DateTime? get expectedDeliveryDate;
/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemCopyWith<OrderItem> get copyWith => _$OrderItemCopyWithImpl<OrderItem>(this as OrderItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItem&&(identical(other.orderItemID, _this.orderItemID) || other.orderItemID == _this.orderItemID)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.serviceName, _this.serviceName) || other.serviceName == _this.serviceName)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unitPrice, _this.unitPrice) || other.unitPrice == _this.unitPrice)&&(identical(other.subTotal, _this.subTotal) || other.subTotal == _this.subTotal)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&(identical(other.expectedDeliveryDate, _this.expectedDeliveryDate) || other.expectedDeliveryDate == _this.expectedDeliveryDate));
}


@override
int get hashCode {
  final _this = this as OrderItem;
  return Object.hash(runtimeType,_this.orderItemID,_this.itemName,_this.serviceName,_this.quantity,_this.unitPrice,_this.subTotal,_this.statusName,_this.expectedDeliveryDate);
}

@override
String toString() {
  final _this = this as OrderItem;
  return 'OrderItem(orderItemID: ${_this.orderItemID}, itemName: ${_this.itemName}, serviceName: ${_this.serviceName}, quantity: ${_this.quantity}, unitPrice: ${_this.unitPrice}, subTotal: ${_this.subTotal}, statusName: ${_this.statusName}, expectedDeliveryDate: ${_this.expectedDeliveryDate})';
}


}

/// @nodoc
abstract mixin class $OrderItemCopyWith<$Res>  {
  factory $OrderItemCopyWith(OrderItem value, $Res Function(OrderItem) _then) = _$OrderItemCopyWithImpl;
@useResult
$Res call({
 int orderItemID, String itemName, String serviceName, int quantity, double unitPrice, double subTotal, String statusName, DateTime? expectedDeliveryDate
});




}
/// @nodoc
class _$OrderItemCopyWithImpl<$Res>
    implements $OrderItemCopyWith<$Res> {
  _$OrderItemCopyWithImpl(this._self, this._then);

  final OrderItem _self;
  final $Res Function(OrderItem) _then;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderItemID = null,Object? itemName = null,Object? serviceName = null,Object? quantity = null,Object? unitPrice = null,Object? subTotal = null,Object? statusName = null,Object? expectedDeliveryDate = freezed,}) {
  return _then(OrderItem(
orderItemID: null == orderItemID ? _self.orderItemID : orderItemID // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,expectedDeliveryDate: freezed == expectedDeliveryDate ? _self.expectedDeliveryDate : expectedDeliveryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItem].
extension OrderItemPatterns on OrderItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItem value)  $default,){
final _that = this;
switch (_that) {
case _OrderItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItem value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderItemID,  String itemName,  String serviceName,  int quantity,  double unitPrice,  double subTotal,  String statusName,  DateTime? expectedDeliveryDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that.orderItemID,_that.itemName,_that.serviceName,_that.quantity,_that.unitPrice,_that.subTotal,_that.statusName,_that.expectedDeliveryDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderItemID,  String itemName,  String serviceName,  int quantity,  double unitPrice,  double subTotal,  String statusName,  DateTime? expectedDeliveryDate)  $default,) {final _that = this;
switch (_that) {
case _OrderItem():
return $default(_that.orderItemID,_that.itemName,_that.serviceName,_that.quantity,_that.unitPrice,_that.subTotal,_that.statusName,_that.expectedDeliveryDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderItemID,  String itemName,  String serviceName,  int quantity,  double unitPrice,  double subTotal,  String statusName,  DateTime? expectedDeliveryDate)?  $default,) {final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that.orderItemID,_that.itemName,_that.serviceName,_that.quantity,_that.unitPrice,_that.subTotal,_that.statusName,_that.expectedDeliveryDate);case _:
  return null;

}
}

}

/// @nodoc


class _OrderItem extends OrderItem {
  const _OrderItem({required this.orderItemID, required this.itemName, required this.serviceName, required this.quantity, required this.unitPrice, required this.subTotal, required this.statusName, this.expectedDeliveryDate}): super._();
  

@override final  int orderItemID;
@override final  String itemName;
@override final  String serviceName;
@override final  int quantity;
@override final  double unitPrice;
@override final  double subTotal;
@override final  String statusName;
@override final  DateTime? expectedDeliveryDate;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemCopyWith<_OrderItem> get copyWith => __$OrderItemCopyWithImpl<_OrderItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItem&&(identical(other.orderItemID, orderItemID) || other.orderItemID == orderItemID)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&(identical(other.expectedDeliveryDate, expectedDeliveryDate) || other.expectedDeliveryDate == expectedDeliveryDate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,orderItemID,itemName,serviceName,quantity,unitPrice,subTotal,statusName,expectedDeliveryDate);
}

@override
String toString() {
    return 'OrderItem(orderItemID: $orderItemID, itemName: $itemName, serviceName: $serviceName, quantity: $quantity, unitPrice: $unitPrice, subTotal: $subTotal, statusName: $statusName, expectedDeliveryDate: $expectedDeliveryDate)';
}


}

/// @nodoc
abstract mixin class _$OrderItemCopyWith<$Res> implements $OrderItemCopyWith<$Res> {
  factory _$OrderItemCopyWith(_OrderItem value, $Res Function(_OrderItem) _then) = __$OrderItemCopyWithImpl;
@override @useResult
$Res call({
 int orderItemID, String itemName, String serviceName, int quantity, double unitPrice, double subTotal, String statusName, DateTime? expectedDeliveryDate
});




}
/// @nodoc
class __$OrderItemCopyWithImpl<$Res>
    implements _$OrderItemCopyWith<$Res> {
  __$OrderItemCopyWithImpl(this._self, this._then);

  final _OrderItem _self;
  final $Res Function(_OrderItem) _then;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderItemID = null,Object? itemName = null,Object? serviceName = null,Object? quantity = null,Object? unitPrice = null,Object? subTotal = null,Object? statusName = null,Object? expectedDeliveryDate = freezed,}) {
  return _then(_OrderItem(
orderItemID: null == orderItemID ? _self.orderItemID : orderItemID // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,expectedDeliveryDate: freezed == expectedDeliveryDate ? _self.expectedDeliveryDate : expectedDeliveryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
