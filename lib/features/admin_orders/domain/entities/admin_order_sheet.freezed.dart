// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_sheet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrderSheet {

 AdminOrderDetails get details; List<OrderStatus> get orderStatuses; List<OrderStatus> get itemStatuses;
/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderSheetCopyWith<AdminOrderSheet> get copyWith => _$AdminOrderSheetCopyWithImpl<AdminOrderSheet>(this as AdminOrderSheet, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminOrderSheet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderSheet&&(identical(other.details, _this.details) || other.details == _this.details)&&const DeepCollectionEquality().equals(other.orderStatuses, _this.orderStatuses)&&const DeepCollectionEquality().equals(other.itemStatuses, _this.itemStatuses));
}


@override
int get hashCode {
  final _this = this as AdminOrderSheet;
  return Object.hash(runtimeType,_this.details,const DeepCollectionEquality().hash(_this.orderStatuses),const DeepCollectionEquality().hash(_this.itemStatuses));
}

@override
String toString() {
  final _this = this as AdminOrderSheet;
  return 'AdminOrderSheet(details: ${_this.details}, orderStatuses: ${_this.orderStatuses}, itemStatuses: ${_this.itemStatuses})';
}


}

/// @nodoc
abstract mixin class $AdminOrderSheetCopyWith<$Res>  {
  factory $AdminOrderSheetCopyWith(AdminOrderSheet value, $Res Function(AdminOrderSheet) _then) = _$AdminOrderSheetCopyWithImpl;
@useResult
$Res call({
 AdminOrderDetails details, List<OrderStatus> orderStatuses, List<OrderStatus> itemStatuses
});


$AdminOrderDetailsCopyWith<$Res> get details;

}
/// @nodoc
class _$AdminOrderSheetCopyWithImpl<$Res>
    implements $AdminOrderSheetCopyWith<$Res> {
  _$AdminOrderSheetCopyWithImpl(this._self, this._then);

  final AdminOrderSheet _self;
  final $Res Function(AdminOrderSheet) _then;

/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? details = null,Object? orderStatuses = null,Object? itemStatuses = null,}) {
  return _then(AdminOrderSheet(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as AdminOrderDetails,orderStatuses: null == orderStatuses ? _self.orderStatuses : orderStatuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,itemStatuses: null == itemStatuses ? _self.itemStatuses : itemStatuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,
  ));
}
/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminOrderDetailsCopyWith<$Res> get details {
  
  return $AdminOrderDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdminOrderSheet].
extension AdminOrderSheetPatterns on AdminOrderSheet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrderSheet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrderSheet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrderSheet value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrderSheet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrderSheet value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrderSheet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AdminOrderDetails details,  List<OrderStatus> orderStatuses,  List<OrderStatus> itemStatuses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrderSheet() when $default != null:
return $default(_that.details,_that.orderStatuses,_that.itemStatuses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AdminOrderDetails details,  List<OrderStatus> orderStatuses,  List<OrderStatus> itemStatuses)  $default,) {final _that = this;
switch (_that) {
case _AdminOrderSheet():
return $default(_that.details,_that.orderStatuses,_that.itemStatuses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AdminOrderDetails details,  List<OrderStatus> orderStatuses,  List<OrderStatus> itemStatuses)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrderSheet() when $default != null:
return $default(_that.details,_that.orderStatuses,_that.itemStatuses);case _:
  return null;

}
}

}

/// @nodoc


class _AdminOrderSheet implements AdminOrderSheet {
  const _AdminOrderSheet({required this.details, required  List<OrderStatus> orderStatuses, required  List<OrderStatus> itemStatuses}): _orderStatuses = orderStatuses,_itemStatuses = itemStatuses;
  

@override final  AdminOrderDetails details;
 final  List<OrderStatus> _orderStatuses;
@override List<OrderStatus> get orderStatuses {
  if (_orderStatuses is EqualUnmodifiableListView) return _orderStatuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderStatuses);
}

 final  List<OrderStatus> _itemStatuses;
@override List<OrderStatus> get itemStatuses {
  if (_itemStatuses is EqualUnmodifiableListView) return _itemStatuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemStatuses);
}


/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrderSheetCopyWith<_AdminOrderSheet> get copyWith => __$AdminOrderSheetCopyWithImpl<_AdminOrderSheet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrderSheet&&(identical(other.details, details) || other.details == details)&&const DeepCollectionEquality().equals(other.orderStatuses, _orderStatuses)&&const DeepCollectionEquality().equals(other.itemStatuses, _itemStatuses));
}


@override
int get hashCode {
    return Object.hash(runtimeType,details,const DeepCollectionEquality().hash(_orderStatuses),const DeepCollectionEquality().hash(_itemStatuses));
}

@override
String toString() {
    return 'AdminOrderSheet(details: $details, orderStatuses: $orderStatuses, itemStatuses: $itemStatuses)';
}


}

/// @nodoc
abstract mixin class _$AdminOrderSheetCopyWith<$Res> implements $AdminOrderSheetCopyWith<$Res> {
  factory _$AdminOrderSheetCopyWith(_AdminOrderSheet value, $Res Function(_AdminOrderSheet) _then) = __$AdminOrderSheetCopyWithImpl;
@override @useResult
$Res call({
 AdminOrderDetails details, List<OrderStatus> orderStatuses, List<OrderStatus> itemStatuses
});


@override $AdminOrderDetailsCopyWith<$Res> get details;

}
/// @nodoc
class __$AdminOrderSheetCopyWithImpl<$Res>
    implements _$AdminOrderSheetCopyWith<$Res> {
  __$AdminOrderSheetCopyWithImpl(this._self, this._then);

  final _AdminOrderSheet _self;
  final $Res Function(_AdminOrderSheet) _then;

/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? details = null,Object? orderStatuses = null,Object? itemStatuses = null,}) {
  return _then(_AdminOrderSheet(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as AdminOrderDetails,orderStatuses: null == orderStatuses ? _self._orderStatuses : orderStatuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,itemStatuses: null == itemStatuses ? _self._itemStatuses : itemStatuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,
  ));
}

/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminOrderDetailsCopyWith<$Res> get details {
  
  return $AdminOrderDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}
}

// dart format on
