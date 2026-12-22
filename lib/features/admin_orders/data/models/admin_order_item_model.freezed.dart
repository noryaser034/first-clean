// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminOrderItemModel {

 int get orderItemID; String get itemName; String get serviceName; int get quantity; double get unitPrice; double get subTotal; String get statusName;@ServerDate() DateTime? get expectedDeliveryDate; String? get tagCode;
/// Create a copy of AdminOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderItemModelCopyWith<AdminOrderItemModel> get copyWith => _$AdminOrderItemModelCopyWithImpl<AdminOrderItemModel>(this as AdminOrderItemModel, _$identity);

  /// Serializes this AdminOrderItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminOrderItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderItemModel&&(identical(other.orderItemID, _this.orderItemID) || other.orderItemID == _this.orderItemID)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.serviceName, _this.serviceName) || other.serviceName == _this.serviceName)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unitPrice, _this.unitPrice) || other.unitPrice == _this.unitPrice)&&(identical(other.subTotal, _this.subTotal) || other.subTotal == _this.subTotal)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&(identical(other.expectedDeliveryDate, _this.expectedDeliveryDate) || other.expectedDeliveryDate == _this.expectedDeliveryDate)&&(identical(other.tagCode, _this.tagCode) || other.tagCode == _this.tagCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminOrderItemModel;
  return Object.hash(runtimeType,_this.orderItemID,_this.itemName,_this.serviceName,_this.quantity,_this.unitPrice,_this.subTotal,_this.statusName,_this.expectedDeliveryDate,_this.tagCode);
}

@override
String toString() {
  final _this = this as AdminOrderItemModel;
  return 'AdminOrderItemModel(orderItemID: ${_this.orderItemID}, itemName: ${_this.itemName}, serviceName: ${_this.serviceName}, quantity: ${_this.quantity}, unitPrice: ${_this.unitPrice}, subTotal: ${_this.subTotal}, statusName: ${_this.statusName}, expectedDeliveryDate: ${_this.expectedDeliveryDate}, tagCode: ${_this.tagCode})';
}


}

/// @nodoc
abstract mixin class $AdminOrderItemModelCopyWith<$Res>  {
  factory $AdminOrderItemModelCopyWith(AdminOrderItemModel value, $Res Function(AdminOrderItemModel) _then) = _$AdminOrderItemModelCopyWithImpl;
@useResult
$Res call({
 int orderItemID, String itemName, String serviceName, int quantity, double unitPrice, double subTotal, String statusName,@ServerDate() DateTime? expectedDeliveryDate, String? tagCode
});




}
/// @nodoc
class _$AdminOrderItemModelCopyWithImpl<$Res>
    implements $AdminOrderItemModelCopyWith<$Res> {
  _$AdminOrderItemModelCopyWithImpl(this._self, this._then);

  final AdminOrderItemModel _self;
  final $Res Function(AdminOrderItemModel) _then;

/// Create a copy of AdminOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderItemID = null,Object? itemName = null,Object? serviceName = null,Object? quantity = null,Object? unitPrice = null,Object? subTotal = null,Object? statusName = null,Object? expectedDeliveryDate = freezed,Object? tagCode = freezed,}) {
  return _then(AdminOrderItemModel(
orderItemID: null == orderItemID ? _self.orderItemID : orderItemID // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,expectedDeliveryDate: freezed == expectedDeliveryDate ? _self.expectedDeliveryDate : expectedDeliveryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,tagCode: freezed == tagCode ? _self.tagCode : tagCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminOrderItemModel].
extension AdminOrderItemModelPatterns on AdminOrderItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrderItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrderItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrderItemModel value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrderItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrderItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrderItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderItemID,  String itemName,  String serviceName,  int quantity,  double unitPrice,  double subTotal,  String statusName, @ServerDate()  DateTime? expectedDeliveryDate,  String? tagCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrderItemModel() when $default != null:
return $default(_that.orderItemID,_that.itemName,_that.serviceName,_that.quantity,_that.unitPrice,_that.subTotal,_that.statusName,_that.expectedDeliveryDate,_that.tagCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderItemID,  String itemName,  String serviceName,  int quantity,  double unitPrice,  double subTotal,  String statusName, @ServerDate()  DateTime? expectedDeliveryDate,  String? tagCode)  $default,) {final _that = this;
switch (_that) {
case _AdminOrderItemModel():
return $default(_that.orderItemID,_that.itemName,_that.serviceName,_that.quantity,_that.unitPrice,_that.subTotal,_that.statusName,_that.expectedDeliveryDate,_that.tagCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderItemID,  String itemName,  String serviceName,  int quantity,  double unitPrice,  double subTotal,  String statusName, @ServerDate()  DateTime? expectedDeliveryDate,  String? tagCode)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrderItemModel() when $default != null:
return $default(_that.orderItemID,_that.itemName,_that.serviceName,_that.quantity,_that.unitPrice,_that.subTotal,_that.statusName,_that.expectedDeliveryDate,_that.tagCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminOrderItemModel extends AdminOrderItemModel {
  const _AdminOrderItemModel({required this.orderItemID, this.itemName = '', this.serviceName = '', this.quantity = 0, this.unitPrice = 0, this.subTotal = 0, this.statusName = '', @ServerDate() this.expectedDeliveryDate, this.tagCode}): super._();
  factory _AdminOrderItemModel.fromJson(Map<String, dynamic> json) => _$AdminOrderItemModelFromJson(json);

@override final  int orderItemID;
@override@JsonKey() final  String itemName;
@override@JsonKey() final  String serviceName;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  double unitPrice;
@override@JsonKey() final  double subTotal;
@override@JsonKey() final  String statusName;
@override@ServerDate() final  DateTime? expectedDeliveryDate;
@override final  String? tagCode;

/// Create a copy of AdminOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrderItemModelCopyWith<_AdminOrderItemModel> get copyWith => __$AdminOrderItemModelCopyWithImpl<_AdminOrderItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminOrderItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrderItemModel&&(identical(other.orderItemID, orderItemID) || other.orderItemID == orderItemID)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&(identical(other.expectedDeliveryDate, expectedDeliveryDate) || other.expectedDeliveryDate == expectedDeliveryDate)&&(identical(other.tagCode, tagCode) || other.tagCode == tagCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderItemID,itemName,serviceName,quantity,unitPrice,subTotal,statusName,expectedDeliveryDate,tagCode);
}

@override
String toString() {
    return 'AdminOrderItemModel(orderItemID: $orderItemID, itemName: $itemName, serviceName: $serviceName, quantity: $quantity, unitPrice: $unitPrice, subTotal: $subTotal, statusName: $statusName, expectedDeliveryDate: $expectedDeliveryDate, tagCode: $tagCode)';
}


}

/// @nodoc
abstract mixin class _$AdminOrderItemModelCopyWith<$Res> implements $AdminOrderItemModelCopyWith<$Res> {
  factory _$AdminOrderItemModelCopyWith(_AdminOrderItemModel value, $Res Function(_AdminOrderItemModel) _then) = __$AdminOrderItemModelCopyWithImpl;
@override @useResult
$Res call({
 int orderItemID, String itemName, String serviceName, int quantity, double unitPrice, double subTotal, String statusName,@ServerDate() DateTime? expectedDeliveryDate, String? tagCode
});




}
/// @nodoc
class __$AdminOrderItemModelCopyWithImpl<$Res>
    implements _$AdminOrderItemModelCopyWith<$Res> {
  __$AdminOrderItemModelCopyWithImpl(this._self, this._then);

  final _AdminOrderItemModel _self;
  final $Res Function(_AdminOrderItemModel) _then;

/// Create a copy of AdminOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderItemID = null,Object? itemName = null,Object? serviceName = null,Object? quantity = null,Object? unitPrice = null,Object? subTotal = null,Object? statusName = null,Object? expectedDeliveryDate = freezed,Object? tagCode = freezed,}) {
  return _then(_AdminOrderItemModel(
orderItemID: null == orderItemID ? _self.orderItemID : orderItemID // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,expectedDeliveryDate: freezed == expectedDeliveryDate ? _self.expectedDeliveryDate : expectedDeliveryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,tagCode: freezed == tagCode ? _self.tagCode : tagCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
