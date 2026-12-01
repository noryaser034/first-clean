// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderStatusModel {

 int get statusID; String get statusName;
/// Create a copy of OrderStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderStatusModelCopyWith<OrderStatusModel> get copyWith => _$OrderStatusModelCopyWithImpl<OrderStatusModel>(this as OrderStatusModel, _$identity);

  /// Serializes this OrderStatusModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderStatusModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatusModel&&(identical(other.statusID, _this.statusID) || other.statusID == _this.statusID)&&(identical(other.statusName, _this.statusName) || other.statusName == _this.statusName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderStatusModel;
  return Object.hash(runtimeType,_this.statusID,_this.statusName);
}

@override
String toString() {
  final _this = this as OrderStatusModel;
  return 'OrderStatusModel(statusID: ${_this.statusID}, statusName: ${_this.statusName})';
}


}

/// @nodoc
abstract mixin class $OrderStatusModelCopyWith<$Res>  {
  factory $OrderStatusModelCopyWith(OrderStatusModel value, $Res Function(OrderStatusModel) _then) = _$OrderStatusModelCopyWithImpl;
@useResult
$Res call({
 int statusID, String statusName
});




}
/// @nodoc
class _$OrderStatusModelCopyWithImpl<$Res>
    implements $OrderStatusModelCopyWith<$Res> {
  _$OrderStatusModelCopyWithImpl(this._self, this._then);

  final OrderStatusModel _self;
  final $Res Function(OrderStatusModel) _then;

/// Create a copy of OrderStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusID = null,Object? statusName = null,}) {
  return _then(OrderStatusModel(
statusID: null == statusID ? _self.statusID : statusID // ignore: cast_nullable_to_non_nullable
as int,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderStatusModel].
extension OrderStatusModelPatterns on OrderStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderStatusModel() when $default != null:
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
case _OrderStatusModel() when $default != null:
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
case _OrderStatusModel():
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
case _OrderStatusModel() when $default != null:
return $default(_that.statusID,_that.statusName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderStatusModel extends OrderStatusModel {
  const _OrderStatusModel({required this.statusID, required this.statusName}): super._();
  factory _OrderStatusModel.fromJson(Map<String, dynamic> json) => _$OrderStatusModelFromJson(json);

@override final  int statusID;
@override final  String statusName;

/// Create a copy of OrderStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderStatusModelCopyWith<_OrderStatusModel> get copyWith => __$OrderStatusModelCopyWithImpl<_OrderStatusModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderStatusModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderStatusModel&&(identical(other.statusID, statusID) || other.statusID == statusID)&&(identical(other.statusName, statusName) || other.statusName == statusName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,statusID,statusName);
}

@override
String toString() {
    return 'OrderStatusModel(statusID: $statusID, statusName: $statusName)';
}


}

/// @nodoc
abstract mixin class _$OrderStatusModelCopyWith<$Res> implements $OrderStatusModelCopyWith<$Res> {
  factory _$OrderStatusModelCopyWith(_OrderStatusModel value, $Res Function(_OrderStatusModel) _then) = __$OrderStatusModelCopyWithImpl;
@override @useResult
$Res call({
 int statusID, String statusName
});




}
/// @nodoc
class __$OrderStatusModelCopyWithImpl<$Res>
    implements _$OrderStatusModelCopyWith<$Res> {
  __$OrderStatusModelCopyWithImpl(this._self, this._then);

  final _OrderStatusModel _self;
  final $Res Function(_OrderStatusModel) _then;

/// Create a copy of OrderStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusID = null,Object? statusName = null,}) {
  return _then(_OrderStatusModel(
statusID: null == statusID ? _self.statusID : statusID // ignore: cast_nullable_to_non_nullable
as int,statusName: null == statusName ? _self.statusName : statusName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
