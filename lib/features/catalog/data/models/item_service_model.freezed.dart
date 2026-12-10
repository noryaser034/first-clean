// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_service_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemServiceModel {

 int get itemServiceID; String get serviceName; double get price; int get durationDays; bool get isDynamicPrice;
/// Create a copy of ItemServiceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemServiceModelCopyWith<ItemServiceModel> get copyWith => _$ItemServiceModelCopyWithImpl<ItemServiceModel>(this as ItemServiceModel, _$identity);

  /// Serializes this ItemServiceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemServiceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemServiceModel&&(identical(other.itemServiceID, _this.itemServiceID) || other.itemServiceID == _this.itemServiceID)&&(identical(other.serviceName, _this.serviceName) || other.serviceName == _this.serviceName)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.durationDays, _this.durationDays) || other.durationDays == _this.durationDays)&&(identical(other.isDynamicPrice, _this.isDynamicPrice) || other.isDynamicPrice == _this.isDynamicPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemServiceModel;
  return Object.hash(runtimeType,_this.itemServiceID,_this.serviceName,_this.price,_this.durationDays,_this.isDynamicPrice);
}

@override
String toString() {
  final _this = this as ItemServiceModel;
  return 'ItemServiceModel(itemServiceID: ${_this.itemServiceID}, serviceName: ${_this.serviceName}, price: ${_this.price}, durationDays: ${_this.durationDays}, isDynamicPrice: ${_this.isDynamicPrice})';
}


}

/// @nodoc
abstract mixin class $ItemServiceModelCopyWith<$Res>  {
  factory $ItemServiceModelCopyWith(ItemServiceModel value, $Res Function(ItemServiceModel) _then) = _$ItemServiceModelCopyWithImpl;
@useResult
$Res call({
 int itemServiceID, String serviceName, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class _$ItemServiceModelCopyWithImpl<$Res>
    implements $ItemServiceModelCopyWith<$Res> {
  _$ItemServiceModelCopyWithImpl(this._self, this._then);

  final ItemServiceModel _self;
  final $Res Function(ItemServiceModel) _then;

/// Create a copy of ItemServiceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemServiceID = null,Object? serviceName = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(ItemServiceModel(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemServiceModel].
extension ItemServiceModelPatterns on ItemServiceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemServiceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemServiceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemServiceModel value)  $default,){
final _that = this;
switch (_that) {
case _ItemServiceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemServiceModel value)?  $default,){
final _that = this;
switch (_that) {
case _ItemServiceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int itemServiceID,  String serviceName,  double price,  int durationDays,  bool isDynamicPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemServiceModel() when $default != null:
return $default(_that.itemServiceID,_that.serviceName,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int itemServiceID,  String serviceName,  double price,  int durationDays,  bool isDynamicPrice)  $default,) {final _that = this;
switch (_that) {
case _ItemServiceModel():
return $default(_that.itemServiceID,_that.serviceName,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int itemServiceID,  String serviceName,  double price,  int durationDays,  bool isDynamicPrice)?  $default,) {final _that = this;
switch (_that) {
case _ItemServiceModel() when $default != null:
return $default(_that.itemServiceID,_that.serviceName,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemServiceModel extends ItemServiceModel {
  const _ItemServiceModel({required this.itemServiceID, required this.serviceName, required this.price, required this.durationDays, this.isDynamicPrice = false}): super._();
  factory _ItemServiceModel.fromJson(Map<String, dynamic> json) => _$ItemServiceModelFromJson(json);

@override final  int itemServiceID;
@override final  String serviceName;
@override final  double price;
@override final  int durationDays;
@override@JsonKey() final  bool isDynamicPrice;

/// Create a copy of ItemServiceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemServiceModelCopyWith<_ItemServiceModel> get copyWith => __$ItemServiceModelCopyWithImpl<_ItemServiceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemServiceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemServiceModel&&(identical(other.itemServiceID, itemServiceID) || other.itemServiceID == itemServiceID)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.price, price) || other.price == price)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.isDynamicPrice, isDynamicPrice) || other.isDynamicPrice == isDynamicPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemServiceID,serviceName,price,durationDays,isDynamicPrice);
}

@override
String toString() {
    return 'ItemServiceModel(itemServiceID: $itemServiceID, serviceName: $serviceName, price: $price, durationDays: $durationDays, isDynamicPrice: $isDynamicPrice)';
}


}

/// @nodoc
abstract mixin class _$ItemServiceModelCopyWith<$Res> implements $ItemServiceModelCopyWith<$Res> {
  factory _$ItemServiceModelCopyWith(_ItemServiceModel value, $Res Function(_ItemServiceModel) _then) = __$ItemServiceModelCopyWithImpl;
@override @useResult
$Res call({
 int itemServiceID, String serviceName, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class __$ItemServiceModelCopyWithImpl<$Res>
    implements _$ItemServiceModelCopyWith<$Res> {
  __$ItemServiceModelCopyWithImpl(this._self, this._then);

  final _ItemServiceModel _self;
  final $Res Function(_ItemServiceModel) _then;

/// Create a copy of ItemServiceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemServiceID = null,Object? serviceName = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(_ItemServiceModel(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
