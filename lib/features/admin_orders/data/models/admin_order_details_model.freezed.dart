// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminOrderDetailsModel {

 int get orderID; double get subTotal; double get discountAmount; double get totalAmount; String get statusName; List<AdminOrderItemModel> get items;@OptionalId() int? get personID;@OptionalId() int? get customerID;
/// Create a copy of AdminOrderDetailsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderDetailsModelCopyWith<AdminOrderDetailsModel> get copyWith => _$AdminOrderDetailsModelCopyWithImpl<AdminOrderDetailsModel>(this as AdminOrderDetailsModel, _$identity);

  /// Serializes this AdminOrderDetailsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminOrderDetailsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderDetailsModel&&(identical(other.orderID, _this.orderID) || other.orderID == _this.orderID)&&(identical(other.subTotal, _this.subTotal) || other.subTotal == _this.subTotal)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.personID, _this.personID) || other.personID == _this.personID)&&(identical(other.customerID, _this.customerID) || other.customerID == _this.customerID));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminOrderDetailsModel;
  return Object.hash(runtimeType,_this.orderID,_this.subTotal,_this.discountAmount,_this.totalAmount,_this.statusName,const DeepCollectionEquality().hash(_this.items),_this.personID,_this.customerID);
}

@override
String toString() {
  final _this = this as AdminOrderDetailsModel;
  return 'AdminOrderDetailsModel(orderID: ${_this.orderID}, subTotal: ${_this.subTotal}, discountAmount: ${_this.discountAmount}, totalAmount: ${_this.totalAmount}, statusName: ${_this.statusName}, items: ${_this.items}, personID: ${_this.personID}, customerID: ${_this.customerID})';
}


}

/// @nodoc
abstract mixin class $AdminOrderDetailsModelCopyWith<$Res>  {
  factory $AdminOrderDetailsModelCopyWith(AdminOrderDetailsModel value, $Res Function(AdminOrderDetailsModel) _then) = _$AdminOrderDetailsModelCopyWithImpl;
@useResult
$Res call({
 int orderID, double subTotal, double discountAmount, double totalAmount, String statusName, List<AdminOrderItemModel> items,@OptionalId() int? personID,@OptionalId() int? customerID
});




}
/// @nodoc
class _$AdminOrderDetailsModelCopyWithImpl<$Res>
    implements $AdminOrderDetailsModelCopyWith<$Res> {
  _$AdminOrderDetailsModelCopyWithImpl(this._self, this._then);

  final AdminOrderDetailsModel _self;
  final $Res Function(AdminOrderDetailsModel) _then;

/// Create a copy of AdminOrderDetailsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderID = null,Object? subTotal = null,Object? discountAmount = null,Object? totalAmount = null,Object? statusName = null,Object? items = null,Object? personID = freezed,Object? customerID = freezed,}) {
  return _then(AdminOrderDetailsModel(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AdminOrderItemModel>,personID: freezed == personID ? _self.personID : personID // ignore: cast_nullable_to_non_nullable
as int?,customerID: freezed == customerID ? _self.customerID : customerID // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminOrderDetailsModel].
extension AdminOrderDetailsModelPatterns on AdminOrderDetailsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrderDetailsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrderDetailsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrderDetailsModel value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrderDetailsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrderDetailsModel value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrderDetailsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderID,  double subTotal,  double discountAmount,  double totalAmount,  String statusName,  List<AdminOrderItemModel> items, @OptionalId()  int? personID, @OptionalId()  int? customerID)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrderDetailsModel() when $default != null:
return $default(_that.orderID,_that.subTotal,_that.discountAmount,_that.totalAmount,_that.statusName,_that.items,_that.personID,_that.customerID);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderID,  double subTotal,  double discountAmount,  double totalAmount,  String statusName,  List<AdminOrderItemModel> items, @OptionalId()  int? personID, @OptionalId()  int? customerID)  $default,) {final _that = this;
switch (_that) {
case _AdminOrderDetailsModel():
return $default(_that.orderID,_that.subTotal,_that.discountAmount,_that.totalAmount,_that.statusName,_that.items,_that.personID,_that.customerID);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderID,  double subTotal,  double discountAmount,  double totalAmount,  String statusName,  List<AdminOrderItemModel> items, @OptionalId()  int? personID, @OptionalId()  int? customerID)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrderDetailsModel() when $default != null:
return $default(_that.orderID,_that.subTotal,_that.discountAmount,_that.totalAmount,_that.statusName,_that.items,_that.personID,_that.customerID);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminOrderDetailsModel extends AdminOrderDetailsModel {
  const _AdminOrderDetailsModel({required this.orderID, required this.subTotal, required this.discountAmount, required this.totalAmount, this.statusName = '',  List<AdminOrderItemModel> items = const <AdminOrderItemModel>[], @OptionalId() this.personID, @OptionalId() this.customerID}): _items = items,super._();
  factory _AdminOrderDetailsModel.fromJson(Map<String, dynamic> json) => _$AdminOrderDetailsModelFromJson(json);

@override final  int orderID;
@override final  double subTotal;
@override final  double discountAmount;
@override final  double totalAmount;
@override@JsonKey() final  String statusName;
 final  List<AdminOrderItemModel> _items;
@override@JsonKey() List<AdminOrderItemModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@OptionalId() final  int? personID;
@override@OptionalId() final  int? customerID;

/// Create a copy of AdminOrderDetailsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrderDetailsModelCopyWith<_AdminOrderDetailsModel> get copyWith => __$AdminOrderDetailsModelCopyWithImpl<_AdminOrderDetailsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminOrderDetailsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrderDetailsModel&&(identical(other.orderID, orderID) || other.orderID == orderID)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.personID, personID) || other.personID == personID)&&(identical(other.customerID, customerID) || other.customerID == customerID));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderID,subTotal,discountAmount,totalAmount,statusName,const DeepCollectionEquality().hash(_items),personID,customerID);
}

@override
String toString() {
    return 'AdminOrderDetailsModel(orderID: $orderID, subTotal: $subTotal, discountAmount: $discountAmount, totalAmount: $totalAmount, statusName: $statusName, items: $items, personID: $personID, customerID: $customerID)';
}


}

/// @nodoc
abstract mixin class _$AdminOrderDetailsModelCopyWith<$Res> implements $AdminOrderDetailsModelCopyWith<$Res> {
  factory _$AdminOrderDetailsModelCopyWith(_AdminOrderDetailsModel value, $Res Function(_AdminOrderDetailsModel) _then) = __$AdminOrderDetailsModelCopyWithImpl;
@override @useResult
$Res call({
 int orderID, double subTotal, double discountAmount, double totalAmount, String statusName, List<AdminOrderItemModel> items,@OptionalId() int? personID,@OptionalId() int? customerID
});




}
/// @nodoc
class __$AdminOrderDetailsModelCopyWithImpl<$Res>
    implements _$AdminOrderDetailsModelCopyWith<$Res> {
  __$AdminOrderDetailsModelCopyWithImpl(this._self, this._then);

  final _AdminOrderDetailsModel _self;
  final $Res Function(_AdminOrderDetailsModel) _then;

/// Create a copy of AdminOrderDetailsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderID = null,Object? subTotal = null,Object? discountAmount = null,Object? totalAmount = null,Object? statusName = null,Object? items = null,Object? personID = freezed,Object? customerID = freezed,}) {
  return _then(_AdminOrderDetailsModel(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AdminOrderItemModel>,personID: freezed == personID ? _self.personID : personID // ignore: cast_nullable_to_non_nullable
as int?,customerID: freezed == customerID ? _self.customerID : customerID // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
