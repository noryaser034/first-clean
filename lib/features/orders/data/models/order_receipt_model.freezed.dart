// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_receipt_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderReceiptModel {

 int get orderID; double get subTotal; double get discountAmount; double get totalAmount;
/// Create a copy of OrderReceiptModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderReceiptModelCopyWith<OrderReceiptModel> get copyWith => _$OrderReceiptModelCopyWithImpl<OrderReceiptModel>(this as OrderReceiptModel, _$identity);

  /// Serializes this OrderReceiptModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderReceiptModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderReceiptModel&&(identical(other.orderID, _this.orderID) || other.orderID == _this.orderID)&&(identical(other.subTotal, _this.subTotal) || other.subTotal == _this.subTotal)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderReceiptModel;
  return Object.hash(runtimeType,_this.orderID,_this.subTotal,_this.discountAmount,_this.totalAmount);
}

@override
String toString() {
  final _this = this as OrderReceiptModel;
  return 'OrderReceiptModel(orderID: ${_this.orderID}, subTotal: ${_this.subTotal}, discountAmount: ${_this.discountAmount}, totalAmount: ${_this.totalAmount})';
}


}

/// @nodoc
abstract mixin class $OrderReceiptModelCopyWith<$Res>  {
  factory $OrderReceiptModelCopyWith(OrderReceiptModel value, $Res Function(OrderReceiptModel) _then) = _$OrderReceiptModelCopyWithImpl;
@useResult
$Res call({
 int orderID, double subTotal, double discountAmount, double totalAmount
});




}
/// @nodoc
class _$OrderReceiptModelCopyWithImpl<$Res>
    implements $OrderReceiptModelCopyWith<$Res> {
  _$OrderReceiptModelCopyWithImpl(this._self, this._then);

  final OrderReceiptModel _self;
  final $Res Function(OrderReceiptModel) _then;

/// Create a copy of OrderReceiptModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderID = null,Object? subTotal = null,Object? discountAmount = null,Object? totalAmount = null,}) {
  return _then(OrderReceiptModel(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderReceiptModel].
extension OrderReceiptModelPatterns on OrderReceiptModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderReceiptModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderReceiptModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderReceiptModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderReceiptModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderReceiptModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderReceiptModel() when $default != null:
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
case _OrderReceiptModel() when $default != null:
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
case _OrderReceiptModel():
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
case _OrderReceiptModel() when $default != null:
return $default(_that.orderID,_that.subTotal,_that.discountAmount,_that.totalAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderReceiptModel extends OrderReceiptModel {
  const _OrderReceiptModel({required this.orderID, required this.subTotal, required this.discountAmount, required this.totalAmount}): super._();
  factory _OrderReceiptModel.fromJson(Map<String, dynamic> json) => _$OrderReceiptModelFromJson(json);

@override final  int orderID;
@override final  double subTotal;
@override final  double discountAmount;
@override final  double totalAmount;

/// Create a copy of OrderReceiptModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderReceiptModelCopyWith<_OrderReceiptModel> get copyWith => __$OrderReceiptModelCopyWithImpl<_OrderReceiptModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderReceiptModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderReceiptModel&&(identical(other.orderID, orderID) || other.orderID == orderID)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderID,subTotal,discountAmount,totalAmount);
}

@override
String toString() {
    return 'OrderReceiptModel(orderID: $orderID, subTotal: $subTotal, discountAmount: $discountAmount, totalAmount: $totalAmount)';
}


}

/// @nodoc
abstract mixin class _$OrderReceiptModelCopyWith<$Res> implements $OrderReceiptModelCopyWith<$Res> {
  factory _$OrderReceiptModelCopyWith(_OrderReceiptModel value, $Res Function(_OrderReceiptModel) _then) = __$OrderReceiptModelCopyWithImpl;
@override @useResult
$Res call({
 int orderID, double subTotal, double discountAmount, double totalAmount
});




}
/// @nodoc
class __$OrderReceiptModelCopyWithImpl<$Res>
    implements _$OrderReceiptModelCopyWith<$Res> {
  __$OrderReceiptModelCopyWithImpl(this._self, this._then);

  final _OrderReceiptModel _self;
  final $Res Function(_OrderReceiptModel) _then;

/// Create a copy of OrderReceiptModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderID = null,Object? subTotal = null,Object? discountAmount = null,Object? totalAmount = null,}) {
  return _then(_OrderReceiptModel(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
