// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'created_order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatedOrderModel {

 int get orderID;
/// Create a copy of CreatedOrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatedOrderModelCopyWith<CreatedOrderModel> get copyWith => _$CreatedOrderModelCopyWithImpl<CreatedOrderModel>(this as CreatedOrderModel, _$identity);

  /// Serializes this CreatedOrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreatedOrderModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatedOrderModel&&(identical(other.orderID, _this.orderID) || other.orderID == _this.orderID));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreatedOrderModel;
  return Object.hash(runtimeType,_this.orderID);
}

@override
String toString() {
  final _this = this as CreatedOrderModel;
  return 'CreatedOrderModel(orderID: ${_this.orderID})';
}


}

/// @nodoc
abstract mixin class $CreatedOrderModelCopyWith<$Res>  {
  factory $CreatedOrderModelCopyWith(CreatedOrderModel value, $Res Function(CreatedOrderModel) _then) = _$CreatedOrderModelCopyWithImpl;
@useResult
$Res call({
 int orderID
});




}
/// @nodoc
class _$CreatedOrderModelCopyWithImpl<$Res>
    implements $CreatedOrderModelCopyWith<$Res> {
  _$CreatedOrderModelCopyWithImpl(this._self, this._then);

  final CreatedOrderModel _self;
  final $Res Function(CreatedOrderModel) _then;

/// Create a copy of CreatedOrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderID = null,}) {
  return _then(CreatedOrderModel(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatedOrderModel].
extension CreatedOrderModelPatterns on CreatedOrderModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatedOrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatedOrderModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatedOrderModel value)  $default,){
final _that = this;
switch (_that) {
case _CreatedOrderModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatedOrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _CreatedOrderModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orderID)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatedOrderModel() when $default != null:
return $default(_that.orderID);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orderID)  $default,) {final _that = this;
switch (_that) {
case _CreatedOrderModel():
return $default(_that.orderID);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orderID)?  $default,) {final _that = this;
switch (_that) {
case _CreatedOrderModel() when $default != null:
return $default(_that.orderID);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatedOrderModel implements CreatedOrderModel {
  const _CreatedOrderModel({required this.orderID});
  factory _CreatedOrderModel.fromJson(Map<String, dynamic> json) => _$CreatedOrderModelFromJson(json);

@override final  int orderID;

/// Create a copy of CreatedOrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatedOrderModelCopyWith<_CreatedOrderModel> get copyWith => __$CreatedOrderModelCopyWithImpl<_CreatedOrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatedOrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatedOrderModel&&(identical(other.orderID, orderID) || other.orderID == orderID));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderID);
}

@override
String toString() {
    return 'CreatedOrderModel(orderID: $orderID)';
}


}

/// @nodoc
abstract mixin class _$CreatedOrderModelCopyWith<$Res> implements $CreatedOrderModelCopyWith<$Res> {
  factory _$CreatedOrderModelCopyWith(_CreatedOrderModel value, $Res Function(_CreatedOrderModel) _then) = __$CreatedOrderModelCopyWithImpl;
@override @useResult
$Res call({
 int orderID
});




}
/// @nodoc
class __$CreatedOrderModelCopyWithImpl<$Res>
    implements _$CreatedOrderModelCopyWith<$Res> {
  __$CreatedOrderModelCopyWithImpl(this._self, this._then);

  final _CreatedOrderModel _self;
  final $Res Function(_CreatedOrderModel) _then;

/// Create a copy of CreatedOrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderID = null,}) {
  return _then(_CreatedOrderModel(
orderID: null == orderID ? _self.orderID : orderID // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
