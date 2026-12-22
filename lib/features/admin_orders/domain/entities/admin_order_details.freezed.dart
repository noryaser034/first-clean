// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrderDetails {

 OrderReceipt get receipt; String get statusName; List<AdminOrderItem> get items; int? get personID; int? get customerID;
/// Create a copy of AdminOrderDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderDetailsCopyWith<AdminOrderDetails> get copyWith => _$AdminOrderDetailsCopyWithImpl<AdminOrderDetails>(this as AdminOrderDetails, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminOrderDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderDetails&&(identical(other.receipt, _this.receipt) || other.receipt == _this.receipt)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.personID, _this.personID) || other.personID == _this.personID)&&(identical(other.customerID, _this.customerID) || other.customerID == _this.customerID));
}


@override
int get hashCode {
  final _this = this as AdminOrderDetails;
  return Object.hash(runtimeType,_this.receipt,_this.statusName,const DeepCollectionEquality().hash(_this.items),_this.personID,_this.customerID);
}

@override
String toString() {
  final _this = this as AdminOrderDetails;
  return 'AdminOrderDetails(receipt: ${_this.receipt}, statusName: ${_this.statusName}, items: ${_this.items}, personID: ${_this.personID}, customerID: ${_this.customerID})';
}


}

/// @nodoc
abstract mixin class $AdminOrderDetailsCopyWith<$Res>  {
  factory $AdminOrderDetailsCopyWith(AdminOrderDetails value, $Res Function(AdminOrderDetails) _then) = _$AdminOrderDetailsCopyWithImpl;
@useResult
$Res call({
 OrderReceipt receipt, String statusName, List<AdminOrderItem> items, int? personID, int? customerID
});


$OrderReceiptCopyWith<$Res> get receipt;

}
/// @nodoc
class _$AdminOrderDetailsCopyWithImpl<$Res>
    implements $AdminOrderDetailsCopyWith<$Res> {
  _$AdminOrderDetailsCopyWithImpl(this._self, this._then);

  final AdminOrderDetails _self;
  final $Res Function(AdminOrderDetails) _then;

/// Create a copy of AdminOrderDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? receipt = null,Object? statusName = null,Object? items = null,Object? personID = freezed,Object? customerID = freezed,}) {
  return _then(AdminOrderDetails(
receipt: null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as OrderReceipt,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AdminOrderItem>,personID: freezed == personID ? _self.personID : personID // ignore: cast_nullable_to_non_nullable
as int?,customerID: freezed == customerID ? _self.customerID : customerID // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of AdminOrderDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderReceiptCopyWith<$Res> get receipt {
  
  return $OrderReceiptCopyWith<$Res>(_self.receipt, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdminOrderDetails].
extension AdminOrderDetailsPatterns on AdminOrderDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrderDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrderDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrderDetails value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrderDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrderDetails value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrderDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderReceipt receipt,  String statusName,  List<AdminOrderItem> items,  int? personID,  int? customerID)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrderDetails() when $default != null:
return $default(_that.receipt,_that.statusName,_that.items,_that.personID,_that.customerID);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderReceipt receipt,  String statusName,  List<AdminOrderItem> items,  int? personID,  int? customerID)  $default,) {final _that = this;
switch (_that) {
case _AdminOrderDetails():
return $default(_that.receipt,_that.statusName,_that.items,_that.personID,_that.customerID);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderReceipt receipt,  String statusName,  List<AdminOrderItem> items,  int? personID,  int? customerID)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrderDetails() when $default != null:
return $default(_that.receipt,_that.statusName,_that.items,_that.personID,_that.customerID);case _:
  return null;

}
}

}

/// @nodoc


class _AdminOrderDetails extends AdminOrderDetails {
  const _AdminOrderDetails({required this.receipt, required this.statusName, required  List<AdminOrderItem> items, this.personID, this.customerID}): _items = items,super._();
  

@override final  OrderReceipt receipt;
@override final  String statusName;
 final  List<AdminOrderItem> _items;
@override List<AdminOrderItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? personID;
@override final  int? customerID;

/// Create a copy of AdminOrderDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrderDetailsCopyWith<_AdminOrderDetails> get copyWith => __$AdminOrderDetailsCopyWithImpl<_AdminOrderDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrderDetails&&(identical(other.receipt, receipt) || other.receipt == receipt)&&(identical(other.statusName, statusName) || other.statusName == statusName)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.personID, personID) || other.personID == personID)&&(identical(other.customerID, customerID) || other.customerID == customerID));
}


@override
int get hashCode {
    return Object.hash(runtimeType,receipt,statusName,const DeepCollectionEquality().hash(_items),personID,customerID);
}

@override
String toString() {
    return 'AdminOrderDetails(receipt: $receipt, statusName: $statusName, items: $items, personID: $personID, customerID: $customerID)';
}


}

/// @nodoc
abstract mixin class _$AdminOrderDetailsCopyWith<$Res> implements $AdminOrderDetailsCopyWith<$Res> {
  factory _$AdminOrderDetailsCopyWith(_AdminOrderDetails value, $Res Function(_AdminOrderDetails) _then) = __$AdminOrderDetailsCopyWithImpl;
@override @useResult
$Res call({
 OrderReceipt receipt, String statusName, List<AdminOrderItem> items, int? personID, int? customerID
});


@override $OrderReceiptCopyWith<$Res> get receipt;

}
/// @nodoc
class __$AdminOrderDetailsCopyWithImpl<$Res>
    implements _$AdminOrderDetailsCopyWith<$Res> {
  __$AdminOrderDetailsCopyWithImpl(this._self, this._then);

  final _AdminOrderDetails _self;
  final $Res Function(_AdminOrderDetails) _then;

/// Create a copy of AdminOrderDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? receipt = null,Object? statusName = null,Object? items = null,Object? personID = freezed,Object? customerID = freezed,}) {
  return _then(_AdminOrderDetails(
receipt: null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as OrderReceipt,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AdminOrderItem>,personID: freezed == personID ? _self.personID : personID // ignore: cast_nullable_to_non_nullable
as int?,customerID: freezed == customerID ? _self.customerID : customerID // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of AdminOrderDetails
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
