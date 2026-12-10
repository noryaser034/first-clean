// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_change_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServiceChangeModel {

 int get itemServiceID; double get price; int get durationDays; bool get isDynamicPrice;
/// Create a copy of ServiceChangeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceChangeModelCopyWith<ServiceChangeModel> get copyWith => _$ServiceChangeModelCopyWithImpl<ServiceChangeModel>(this as ServiceChangeModel, _$identity);

  /// Serializes this ServiceChangeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServiceChangeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceChangeModel&&(identical(other.itemServiceID, _this.itemServiceID) || other.itemServiceID == _this.itemServiceID)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.durationDays, _this.durationDays) || other.durationDays == _this.durationDays)&&(identical(other.isDynamicPrice, _this.isDynamicPrice) || other.isDynamicPrice == _this.isDynamicPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServiceChangeModel;
  return Object.hash(runtimeType,_this.itemServiceID,_this.price,_this.durationDays,_this.isDynamicPrice);
}

@override
String toString() {
  final _this = this as ServiceChangeModel;
  return 'ServiceChangeModel(itemServiceID: ${_this.itemServiceID}, price: ${_this.price}, durationDays: ${_this.durationDays}, isDynamicPrice: ${_this.isDynamicPrice})';
}


}

/// @nodoc
abstract mixin class $ServiceChangeModelCopyWith<$Res>  {
  factory $ServiceChangeModelCopyWith(ServiceChangeModel value, $Res Function(ServiceChangeModel) _then) = _$ServiceChangeModelCopyWithImpl;
@useResult
$Res call({
 int itemServiceID, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class _$ServiceChangeModelCopyWithImpl<$Res>
    implements $ServiceChangeModelCopyWith<$Res> {
  _$ServiceChangeModelCopyWithImpl(this._self, this._then);

  final ServiceChangeModel _self;
  final $Res Function(ServiceChangeModel) _then;

/// Create a copy of ServiceChangeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemServiceID = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(ServiceChangeModel(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceChangeModel].
extension ServiceChangeModelPatterns on ServiceChangeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceChangeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceChangeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceChangeModel value)  $default,){
final _that = this;
switch (_that) {
case _ServiceChangeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceChangeModel value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceChangeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int itemServiceID,  double price,  int durationDays,  bool isDynamicPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceChangeModel() when $default != null:
return $default(_that.itemServiceID,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int itemServiceID,  double price,  int durationDays,  bool isDynamicPrice)  $default,) {final _that = this;
switch (_that) {
case _ServiceChangeModel():
return $default(_that.itemServiceID,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int itemServiceID,  double price,  int durationDays,  bool isDynamicPrice)?  $default,) {final _that = this;
switch (_that) {
case _ServiceChangeModel() when $default != null:
return $default(_that.itemServiceID,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceChangeModel implements ServiceChangeModel {
  const _ServiceChangeModel({required this.itemServiceID, required this.price, required this.durationDays, required this.isDynamicPrice});
  factory _ServiceChangeModel.fromJson(Map<String, dynamic> json) => _$ServiceChangeModelFromJson(json);

@override final  int itemServiceID;
@override final  double price;
@override final  int durationDays;
@override final  bool isDynamicPrice;

/// Create a copy of ServiceChangeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceChangeModelCopyWith<_ServiceChangeModel> get copyWith => __$ServiceChangeModelCopyWithImpl<_ServiceChangeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceChangeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceChangeModel&&(identical(other.itemServiceID, itemServiceID) || other.itemServiceID == itemServiceID)&&(identical(other.price, price) || other.price == price)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.isDynamicPrice, isDynamicPrice) || other.isDynamicPrice == isDynamicPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemServiceID,price,durationDays,isDynamicPrice);
}

@override
String toString() {
    return 'ServiceChangeModel(itemServiceID: $itemServiceID, price: $price, durationDays: $durationDays, isDynamicPrice: $isDynamicPrice)';
}


}

/// @nodoc
abstract mixin class _$ServiceChangeModelCopyWith<$Res> implements $ServiceChangeModelCopyWith<$Res> {
  factory _$ServiceChangeModelCopyWith(_ServiceChangeModel value, $Res Function(_ServiceChangeModel) _then) = __$ServiceChangeModelCopyWithImpl;
@override @useResult
$Res call({
 int itemServiceID, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class __$ServiceChangeModelCopyWithImpl<$Res>
    implements _$ServiceChangeModelCopyWith<$Res> {
  __$ServiceChangeModelCopyWithImpl(this._self, this._then);

  final _ServiceChangeModel _self;
  final $Res Function(_ServiceChangeModel) _then;

/// Create a copy of ServiceChangeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemServiceID = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(_ServiceChangeModel(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
