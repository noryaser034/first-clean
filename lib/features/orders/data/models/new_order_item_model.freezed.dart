// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_order_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NewOrderItemModel {

 int get itemServiceID; int get quantity;
/// Create a copy of NewOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewOrderItemModelCopyWith<NewOrderItemModel> get copyWith => _$NewOrderItemModelCopyWithImpl<NewOrderItemModel>(this as NewOrderItemModel, _$identity);

  /// Serializes this NewOrderItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NewOrderItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewOrderItemModel&&(identical(other.itemServiceID, _this.itemServiceID) || other.itemServiceID == _this.itemServiceID)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NewOrderItemModel;
  return Object.hash(runtimeType,_this.itemServiceID,_this.quantity);
}

@override
String toString() {
  final _this = this as NewOrderItemModel;
  return 'NewOrderItemModel(itemServiceID: ${_this.itemServiceID}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $NewOrderItemModelCopyWith<$Res>  {
  factory $NewOrderItemModelCopyWith(NewOrderItemModel value, $Res Function(NewOrderItemModel) _then) = _$NewOrderItemModelCopyWithImpl;
@useResult
$Res call({
 int itemServiceID, int quantity
});




}
/// @nodoc
class _$NewOrderItemModelCopyWithImpl<$Res>
    implements $NewOrderItemModelCopyWith<$Res> {
  _$NewOrderItemModelCopyWithImpl(this._self, this._then);

  final NewOrderItemModel _self;
  final $Res Function(NewOrderItemModel) _then;

/// Create a copy of NewOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemServiceID = null,Object? quantity = null,}) {
  return _then(NewOrderItemModel(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NewOrderItemModel].
extension NewOrderItemModelPatterns on NewOrderItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewOrderItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewOrderItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewOrderItemModel value)  $default,){
final _that = this;
switch (_that) {
case _NewOrderItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewOrderItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _NewOrderItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int itemServiceID,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewOrderItemModel() when $default != null:
return $default(_that.itemServiceID,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int itemServiceID,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _NewOrderItemModel():
return $default(_that.itemServiceID,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int itemServiceID,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _NewOrderItemModel() when $default != null:
return $default(_that.itemServiceID,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NewOrderItemModel implements NewOrderItemModel {
  const _NewOrderItemModel({required this.itemServiceID, required this.quantity});
  factory _NewOrderItemModel.fromJson(Map<String, dynamic> json) => _$NewOrderItemModelFromJson(json);

@override final  int itemServiceID;
@override final  int quantity;

/// Create a copy of NewOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewOrderItemModelCopyWith<_NewOrderItemModel> get copyWith => __$NewOrderItemModelCopyWithImpl<_NewOrderItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewOrderItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewOrderItemModel&&(identical(other.itemServiceID, itemServiceID) || other.itemServiceID == itemServiceID)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemServiceID,quantity);
}

@override
String toString() {
    return 'NewOrderItemModel(itemServiceID: $itemServiceID, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$NewOrderItemModelCopyWith<$Res> implements $NewOrderItemModelCopyWith<$Res> {
  factory _$NewOrderItemModelCopyWith(_NewOrderItemModel value, $Res Function(_NewOrderItemModel) _then) = __$NewOrderItemModelCopyWithImpl;
@override @useResult
$Res call({
 int itemServiceID, int quantity
});




}
/// @nodoc
class __$NewOrderItemModelCopyWithImpl<$Res>
    implements _$NewOrderItemModelCopyWith<$Res> {
  __$NewOrderItemModelCopyWithImpl(this._self, this._then);

  final _NewOrderItemModel _self;
  final $Res Function(_NewOrderItemModel) _then;

/// Create a copy of NewOrderItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemServiceID = null,Object? quantity = null,}) {
  return _then(_NewOrderItemModel(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
