// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderStatus {

 int get statusID; String get statusName;
/// Create a copy of OrderStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderStatusCopyWith<OrderStatus> get copyWith => _$OrderStatusCopyWithImpl<OrderStatus>(this as OrderStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatus&&(identical(other.statusID, _this.statusID) || other.statusID == _this.statusID)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName));
}


@override
int get hashCode {
  final _this = this as OrderStatus;
  return Object.hash(runtimeType,_this.statusID,_this.statusName);
}

@override
String toString() {
  final _this = this as OrderStatus;
  return 'OrderStatus(statusID: ${_this.statusID}, statusName: ${_this.statusName})';
}


}

/// @nodoc
abstract mixin class $OrderStatusCopyWith<$Res>  {
  factory $OrderStatusCopyWith(OrderStatus value, $Res Function(OrderStatus) _then) = _$OrderStatusCopyWithImpl;
@useResult
$Res call({
 int statusID, String statusName
});




}
/// @nodoc
class _$OrderStatusCopyWithImpl<$Res>
    implements $OrderStatusCopyWith<$Res> {
  _$OrderStatusCopyWithImpl(this._self, this._then);

  final OrderStatus _self;
  final $Res Function(OrderStatus) _then;

/// Create a copy of OrderStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusID = null,Object? statusName = null,}) {
  return _then(OrderStatus(
statusID: null == statusID ? _self.statusID : statusID // ignore: cast_nullable_to_non_nullable
as int,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderStatus].
extension OrderStatusPatterns on OrderStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderStatus value)  $default,){
final _that = this;
switch (_that) {
case _OrderStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderStatus value)?  $default,){
final _that = this;
switch (_that) {
case _OrderStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int statusID,  String statusName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderStatus() when $default != null:
return $default(_that.statusID,_that.statusName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int statusID,  String statusName)  $default,) {final _that = this;
switch (_that) {
case _OrderStatus():
return $default(_that.statusID,_that.statusName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int statusID,  String statusName)?  $default,) {final _that = this;
switch (_that) {
case _OrderStatus() when $default != null:
return $default(_that.statusID,_that.statusName);case _:
  return null;

}
}

}

/// @nodoc


class _OrderStatus implements OrderStatus {
  const _OrderStatus({required this.statusID, required this.statusName});
  

@override final  int statusID;
@override final  String statusName;

/// Create a copy of OrderStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderStatusCopyWith<_OrderStatus> get copyWith => __$OrderStatusCopyWithImpl<_OrderStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderStatus&&(identical(other.statusID, statusID) || other.statusID == statusID)&&(identical(other.statusName, statusName) || other.statusName == statusName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,statusID,statusName);
}

@override
String toString() {
    return 'OrderStatus(statusID: $statusID, statusName: $statusName)';
}


}

/// @nodoc
abstract mixin class _$OrderStatusCopyWith<$Res> implements $OrderStatusCopyWith<$Res> {
  factory _$OrderStatusCopyWith(_OrderStatus value, $Res Function(_OrderStatus) _then) = __$OrderStatusCopyWithImpl;
@override @useResult
$Res call({
 int statusID, String statusName
});




}
/// @nodoc
class __$OrderStatusCopyWithImpl<$Res>
    implements _$OrderStatusCopyWith<$Res> {
  __$OrderStatusCopyWithImpl(this._self, this._then);

  final _OrderStatus _self;
  final $Res Function(_OrderStatus) _then;

/// Create a copy of OrderStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusID = null,Object? statusName = null,}) {
  return _then(_OrderStatus(
statusID: null == statusID ? _self.statusID : statusID // ignore: cast_nullable_to_non_nullable
as int,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
