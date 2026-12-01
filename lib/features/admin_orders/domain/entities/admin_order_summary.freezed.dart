// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrderSummary {

 int get orderID; double get totalAmount; int get statusID; String get statusName; int? get personID; int? get customerID;
/// Create a copy of AdminOrderSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderSummaryCopyWith<AdminOrderSummary> get copyWith => _$AdminOrderSummaryCopyWithImpl<AdminOrderSummary>(this as AdminOrderSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminOrderSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderSummary&&(identical(other.orderID, _this.orderID) || other.orderID == _this.orderID)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount)&&(identical(other.statusID, _this.statusID) || other.statusID == _this.statusID)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&(identical(other.personID, _this.personID) || other.personID == _this.personID)&&(identical(other.customerID, _this.customerID) || other.customerID == _this.customerID));
}


@override
int get hashCode {
  final _this = this as AdminOrderSummary;
  return Object.hash(runtimeType,_this.orderID,_this.totalAmount,_this.statusID,_this.statusName,_this.personID,_this.customerID);
}

@override
String toString() {
  final _this = this as AdminOrderSummary;
  return 'AdminOrderSummary(orderID: ${_this.orderID}, totalAmount: ${_this.totalAmount}, statusID: ${_this.statusID}, statusName: ${_this.statusName}, personID: ${_this.personID}, customerID: ${_this.customerID})';
}


}

/// @nodoc
abstract mixin class $AdminOrderSummaryCopyWith<$Res>  {
  factory $AdminOrderSummaryCopyWith(AdminOrderSummary value, $Res Function(AdminOrderSummary) _then) = _$AdminOrderSummaryCopyWithImpl;
@useResult
$Res call({
 int orderID, double totalAmount, int statusID, String statusName, int? personID, int? customerID
});




}
/// @nodoc
class _$AdminOrderSummaryCopyWithImpl<$Res>
    implements $AdminOrderSummaryCopyWith<$Res> {
  _$AdminOrderSummaryCopyWithImpl(this._self, this._then);

  final AdminOrderSummary _self;
  final $Res Function(AdminOrderSummary) _then;

/// Create a copy of AdminOrderSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderID = null,Object? totalAmount = null,Object? statusID = null,Object? statusName = null,Object? personID = freezed,Object? customerID = freezed,}) {
  return _then(AdminOrderSummary(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,statusID: null == statusID ? _self.statusID : statusID // ignore: cast_nullable_to_non_nullable
as int,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,personID: freezed == personID ? _self.personID : personID // ignore: cast_nullable_to_non_nullable
as int?,customerID: freezed == customerID ? _self.customerID : customerID // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminOrderSummary].
extension AdminOrderSummaryPatterns on AdminOrderSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrderSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrderSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrderSummary value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrderSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrderSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrderSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderID,  double totalAmount,  int statusID,  String statusName,  int? personID,  int? customerID)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrderSummary() when $default != null:
return $default(_that.orderID,_that.totalAmount,_that.statusID,_that.statusName,_that.personID,_that.customerID);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderID,  double totalAmount,  int statusID,  String statusName,  int? personID,  int? customerID)  $default,) {final _that = this;
switch (_that) {
case _AdminOrderSummary():
return $default(_that.orderID,_that.totalAmount,_that.statusID,_that.statusName,_that.personID,_that.customerID);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderID,  double totalAmount,  int statusID,  String statusName,  int? personID,  int? customerID)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrderSummary() when $default != null:
return $default(_that.orderID,_that.totalAmount,_that.statusID,_that.statusName,_that.personID,_that.customerID);case _:
  return null;

}
}

}

/// @nodoc


class _AdminOrderSummary extends AdminOrderSummary {
  const _AdminOrderSummary({required this.orderID, required this.totalAmount, required this.statusID, required this.statusName, this.personID, this.customerID}): super._();
  

@override final  int orderID;
@override final  double totalAmount;
@override final  int statusID;
@override final  String statusName;
@override final  int? personID;
@override final  int? customerID;

/// Create a copy of AdminOrderSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrderSummaryCopyWith<_AdminOrderSummary> get copyWith => __$AdminOrderSummaryCopyWithImpl<_AdminOrderSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrderSummary&&(identical(other.orderID, orderID) || other.orderID == orderID)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.statusID, statusID) || other.statusID == statusID)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&(identical(other.personID, personID) || other.personID == personID)&&(identical(other.customerID, customerID) || other.customerID == customerID));
}


@override
int get hashCode {
    return Object.hash(runtimeType,orderID,totalAmount,statusID,statusName,personID,customerID);
}

@override
String toString() {
    return 'AdminOrderSummary(orderID: $orderID, totalAmount: $totalAmount, statusID: $statusID, statusName: $statusName, personID: $personID, customerID: $customerID)';
}


}

/// @nodoc
abstract mixin class _$AdminOrderSummaryCopyWith<$Res> implements $AdminOrderSummaryCopyWith<$Res> {
  factory _$AdminOrderSummaryCopyWith(_AdminOrderSummary value, $Res Function(_AdminOrderSummary) _then) = __$AdminOrderSummaryCopyWithImpl;
@override @useResult
$Res call({
 int orderID, double totalAmount, int statusID, String statusName, int? personID, int? customerID
});




}
/// @nodoc
class __$AdminOrderSummaryCopyWithImpl<$Res>
    implements _$AdminOrderSummaryCopyWith<$Res> {
  __$AdminOrderSummaryCopyWithImpl(this._self, this._then);

  final _AdminOrderSummary _self;
  final $Res Function(_AdminOrderSummary) _then;

/// Create a copy of AdminOrderSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderID = null,Object? totalAmount = null,Object? statusID = null,Object? statusName = null,Object? personID = freezed,Object? customerID = freezed,}) {
  return _then(_AdminOrderSummary(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,statusID: null == statusID ? _self.statusID : statusID // ignore: cast_nullable_to_non_nullable
as int,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,personID: freezed == personID ? _self.personID : personID // ignore: cast_nullable_to_non_nullable
as int?,customerID: freezed == customerID ? _self.customerID : customerID // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
