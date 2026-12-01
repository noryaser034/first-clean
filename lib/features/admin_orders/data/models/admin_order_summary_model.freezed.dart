// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminOrderSummaryModel {

 int get orderID; double get totalAmount; int get statusID; String get statusName;@OptionalId() int? get personID;@OptionalId() int? get customerID;
/// Create a copy of AdminOrderSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderSummaryModelCopyWith<AdminOrderSummaryModel> get copyWith => _$AdminOrderSummaryModelCopyWithImpl<AdminOrderSummaryModel>(this as AdminOrderSummaryModel, _$identity);

  /// Serializes this AdminOrderSummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminOrderSummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderSummaryModel&&(identical(other.orderID, _this.orderID) || other.orderID == _this.orderID)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount)&&(identical(other.statusID, _this.statusID) || other.statusID == _this.statusID)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&(identical(other.personID, _this.personID) || other.personID == _this.personID)&&(identical(other.customerID, _this.customerID) || other.customerID == _this.customerID));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminOrderSummaryModel;
  return Object.hash(runtimeType,_this.orderID,_this.totalAmount,_this.statusID,_this.statusName,_this.personID,_this.customerID);
}

@override
String toString() {
  final _this = this as AdminOrderSummaryModel;
  return 'AdminOrderSummaryModel(orderID: ${_this.orderID}, totalAmount: ${_this.totalAmount}, statusID: ${_this.statusID}, statusName: ${_this.statusName}, personID: ${_this.personID}, customerID: ${_this.customerID})';
}


}

/// @nodoc
abstract mixin class $AdminOrderSummaryModelCopyWith<$Res>  {
  factory $AdminOrderSummaryModelCopyWith(AdminOrderSummaryModel value, $Res Function(AdminOrderSummaryModel) _then) = _$AdminOrderSummaryModelCopyWithImpl;
@useResult
$Res call({
 int orderID, double totalAmount, int statusID, String statusName,@OptionalId() int? personID,@OptionalId() int? customerID
});




}
/// @nodoc
class _$AdminOrderSummaryModelCopyWithImpl<$Res>
    implements $AdminOrderSummaryModelCopyWith<$Res> {
  _$AdminOrderSummaryModelCopyWithImpl(this._self, this._then);

  final AdminOrderSummaryModel _self;
  final $Res Function(AdminOrderSummaryModel) _then;

/// Create a copy of AdminOrderSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderID = null,Object? totalAmount = null,Object? statusID = null,Object? statusName = null,Object? personID = freezed,Object? customerID = freezed,}) {
  return _then(AdminOrderSummaryModel(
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


/// Adds pattern-matching-related methods to [AdminOrderSummaryModel].
extension AdminOrderSummaryModelPatterns on AdminOrderSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrderSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrderSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrderSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrderSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrderSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrderSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderID,  double totalAmount,  int statusID,  String statusName, @OptionalId()  int? personID, @OptionalId()  int? customerID)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrderSummaryModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderID,  double totalAmount,  int statusID,  String statusName, @OptionalId()  int? personID, @OptionalId()  int? customerID)  $default,) {final _that = this;
switch (_that) {
case _AdminOrderSummaryModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderID,  double totalAmount,  int statusID,  String statusName, @OptionalId()  int? personID, @OptionalId()  int? customerID)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrderSummaryModel() when $default != null:
return $default(_that.orderID,_that.totalAmount,_that.statusID,_that.statusName,_that.personID,_that.customerID);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminOrderSummaryModel extends AdminOrderSummaryModel {
  const _AdminOrderSummaryModel({required this.orderID, required this.totalAmount, this.statusID = 0, this.statusName = '', @OptionalId() this.personID, @OptionalId() this.customerID}): super._();
  factory _AdminOrderSummaryModel.fromJson(Map<String, dynamic> json) => _$AdminOrderSummaryModelFromJson(json);

@override final  int orderID;
@override final  double totalAmount;
@override@JsonKey() final  int statusID;
@override@JsonKey() final  String statusName;
@override@OptionalId() final  int? personID;
@override@OptionalId() final  int? customerID;

/// Create a copy of AdminOrderSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrderSummaryModelCopyWith<_AdminOrderSummaryModel> get copyWith => __$AdminOrderSummaryModelCopyWithImpl<_AdminOrderSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminOrderSummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrderSummaryModel&&(identical(other.orderID, orderID) || other.orderID == orderID)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.statusID, statusID) || other.statusID == statusID)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&(identical(other.personID, personID) || other.personID == personID)&&(identical(other.customerID, customerID) || other.customerID == customerID));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderID,totalAmount,statusID,statusName,personID,customerID);
}

@override
String toString() {
    return 'AdminOrderSummaryModel(orderID: $orderID, totalAmount: $totalAmount, statusID: $statusID, statusName: $statusName, personID: $personID, customerID: $customerID)';
}


}

/// @nodoc
abstract mixin class _$AdminOrderSummaryModelCopyWith<$Res> implements $AdminOrderSummaryModelCopyWith<$Res> {
  factory _$AdminOrderSummaryModelCopyWith(_AdminOrderSummaryModel value, $Res Function(_AdminOrderSummaryModel) _then) = __$AdminOrderSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 int orderID, double totalAmount, int statusID, String statusName,@OptionalId() int? personID,@OptionalId() int? customerID
});




}
/// @nodoc
class __$AdminOrderSummaryModelCopyWithImpl<$Res>
    implements _$AdminOrderSummaryModelCopyWith<$Res> {
  __$AdminOrderSummaryModelCopyWithImpl(this._self, this._then);

  final _AdminOrderSummaryModel _self;
  final $Res Function(_AdminOrderSummaryModel) _then;

/// Create a copy of AdminOrderSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderID = null,Object? totalAmount = null,Object? statusID = null,Object? statusName = null,Object? personID = freezed,Object? customerID = freezed,}) {
  return _then(_AdminOrderSummaryModel(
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
