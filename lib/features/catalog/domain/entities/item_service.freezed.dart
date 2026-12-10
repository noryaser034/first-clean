// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ItemService {

 int get itemServiceID; String get serviceName; double get price; int get durationDays; bool get isDynamicPrice;
/// Create a copy of ItemService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemServiceCopyWith<ItemService> get copyWith => _$ItemServiceCopyWithImpl<ItemService>(this as ItemService, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ItemService;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemService&&(identical(other.itemServiceID, _this.itemServiceID) || other.itemServiceID == _this.itemServiceID)&&(identical(other.serviceName, _this.serviceName) || other.serviceName == _this.serviceName)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.durationDays, _this.durationDays) || other.durationDays == _this.durationDays)&&(identical(other.isDynamicPrice, _this.isDynamicPrice) || other.isDynamicPrice == _this.isDynamicPrice));
}


@override
int get hashCode {
  final _this = this as ItemService;
  return Object.hash(runtimeType,_this.itemServiceID,_this.serviceName,_this.price,_this.durationDays,_this.isDynamicPrice);
}

@override
String toString() {
  final _this = this as ItemService;
  return 'ItemService(itemServiceID: ${_this.itemServiceID}, serviceName: ${_this.serviceName}, price: ${_this.price}, durationDays: ${_this.durationDays}, isDynamicPrice: ${_this.isDynamicPrice})';
}


}

/// @nodoc
abstract mixin class $ItemServiceCopyWith<$Res>  {
  factory $ItemServiceCopyWith(ItemService value, $Res Function(ItemService) _then) = _$ItemServiceCopyWithImpl;
@useResult
$Res call({
 int itemServiceID, String serviceName, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class _$ItemServiceCopyWithImpl<$Res>
    implements $ItemServiceCopyWith<$Res> {
  _$ItemServiceCopyWithImpl(this._self, this._then);

  final ItemService _self;
  final $Res Function(ItemService) _then;

/// Create a copy of ItemService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemServiceID = null,Object? serviceName = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(ItemService(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemService].
extension ItemServicePatterns on ItemService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemService value)  $default,){
final _that = this;
switch (_that) {
case _ItemService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemService value)?  $default,){
final _that = this;
switch (_that) {
case _ItemService() when $default != null:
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
case _ItemService() when $default != null:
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
case _ItemService():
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
case _ItemService() when $default != null:
return $default(_that.itemServiceID,_that.serviceName,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
  return null;

}
}

}

/// @nodoc


class _ItemService extends ItemService {
  const _ItemService({required this.itemServiceID, required this.serviceName, required this.price, required this.durationDays, this.isDynamicPrice = false}): super._();
  

@override final  int itemServiceID;
@override final  String serviceName;
@override final  double price;
@override final  int durationDays;
@override@JsonKey() final  bool isDynamicPrice;

/// Create a copy of ItemService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemServiceCopyWith<_ItemService> get copyWith => __$ItemServiceCopyWithImpl<_ItemService>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemService&&(identical(other.itemServiceID, itemServiceID) || other.itemServiceID == itemServiceID)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.price, price) || other.price == price)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.isDynamicPrice, isDynamicPrice) || other.isDynamicPrice == isDynamicPrice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemServiceID,serviceName,price,durationDays,isDynamicPrice);
}

@override
String toString() {
    return 'ItemService(itemServiceID: $itemServiceID, serviceName: $serviceName, price: $price, durationDays: $durationDays, isDynamicPrice: $isDynamicPrice)';
}


}

/// @nodoc
abstract mixin class _$ItemServiceCopyWith<$Res> implements $ItemServiceCopyWith<$Res> {
  factory _$ItemServiceCopyWith(_ItemService value, $Res Function(_ItemService) _then) = __$ItemServiceCopyWithImpl;
@override @useResult
$Res call({
 int itemServiceID, String serviceName, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class __$ItemServiceCopyWithImpl<$Res>
    implements _$ItemServiceCopyWith<$Res> {
  __$ItemServiceCopyWithImpl(this._self, this._then);

  final _ItemService _self;
  final $Res Function(_ItemService) _then;

/// Create a copy of ItemService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemServiceID = null,Object? serviceName = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(_ItemService(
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
