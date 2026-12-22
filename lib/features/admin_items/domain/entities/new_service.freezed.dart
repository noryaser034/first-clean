// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewService {

 int get itemID; String get serviceName; double get price; int get durationDays; bool get isDynamicPrice;
/// Create a copy of NewService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewServiceCopyWith<NewService> get copyWith => _$NewServiceCopyWithImpl<NewService>(this as NewService, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NewService;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewService&&(identical(other.itemID, _this.itemID) || other.itemID == _this.itemID)&&(identical(other.serviceName, _this.serviceName) || other.serviceName == _this.serviceName)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.durationDays, _this.durationDays) || other.durationDays == _this.durationDays)&&(identical(other.isDynamicPrice, _this.isDynamicPrice) || other.isDynamicPrice == _this.isDynamicPrice));
}


@override
int get hashCode {
  final _this = this as NewService;
  return Object.hash(runtimeType,_this.itemID,_this.serviceName,_this.price,_this.durationDays,_this.isDynamicPrice);
}

@override
String toString() {
  final _this = this as NewService;
  return 'NewService(itemID: ${_this.itemID}, serviceName: ${_this.serviceName}, price: ${_this.price}, durationDays: ${_this.durationDays}, isDynamicPrice: ${_this.isDynamicPrice})';
}


}

/// @nodoc
abstract mixin class $NewServiceCopyWith<$Res>  {
  factory $NewServiceCopyWith(NewService value, $Res Function(NewService) _then) = _$NewServiceCopyWithImpl;
@useResult
$Res call({
 int itemID, String serviceName, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class _$NewServiceCopyWithImpl<$Res>
    implements $NewServiceCopyWith<$Res> {
  _$NewServiceCopyWithImpl(this._self, this._then);

  final NewService _self;
  final $Res Function(NewService) _then;

/// Create a copy of NewService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemID = null,Object? serviceName = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(NewService(
itemID: null == itemID ? _self.itemID : itemID // ignore: cast_nullable_to_non_nullable
as int,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NewService].
extension NewServicePatterns on NewService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewService value)  $default,){
final _that = this;
switch (_that) {
case _NewService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewService value)?  $default,){
final _that = this;
switch (_that) {
case _NewService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int itemID,  String serviceName,  double price,  int durationDays,  bool isDynamicPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewService() when $default != null:
return $default(_that.itemID,_that.serviceName,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int itemID,  String serviceName,  double price,  int durationDays,  bool isDynamicPrice)  $default,) {final _that = this;
switch (_that) {
case _NewService():
return $default(_that.itemID,_that.serviceName,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int itemID,  String serviceName,  double price,  int durationDays,  bool isDynamicPrice)?  $default,) {final _that = this;
switch (_that) {
case _NewService() when $default != null:
return $default(_that.itemID,_that.serviceName,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
  return null;

}
}

}

/// @nodoc


class _NewService implements NewService {
  const _NewService({required this.itemID, required this.serviceName, required this.price, required this.durationDays, this.isDynamicPrice = false});
  

@override final  int itemID;
@override final  String serviceName;
@override final  double price;
@override final  int durationDays;
@override@JsonKey() final  bool isDynamicPrice;

/// Create a copy of NewService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewServiceCopyWith<_NewService> get copyWith => __$NewServiceCopyWithImpl<_NewService>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewService&&(identical(other.itemID, itemID) || other.itemID == itemID)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.price, price) || other.price == price)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.isDynamicPrice, isDynamicPrice) || other.isDynamicPrice == isDynamicPrice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemID,serviceName,price,durationDays,isDynamicPrice);
}

@override
String toString() {
    return 'NewService(itemID: $itemID, serviceName: $serviceName, price: $price, durationDays: $durationDays, isDynamicPrice: $isDynamicPrice)';
}


}

/// @nodoc
abstract mixin class _$NewServiceCopyWith<$Res> implements $NewServiceCopyWith<$Res> {
  factory _$NewServiceCopyWith(_NewService value, $Res Function(_NewService) _then) = __$NewServiceCopyWithImpl;
@override @useResult
$Res call({
 int itemID, String serviceName, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class __$NewServiceCopyWithImpl<$Res>
    implements _$NewServiceCopyWith<$Res> {
  __$NewServiceCopyWithImpl(this._self, this._then);

  final _NewService _self;
  final $Res Function(_NewService) _then;

/// Create a copy of NewService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemID = null,Object? serviceName = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(_NewService(
itemID: null == itemID ? _self.itemID : itemID // ignore: cast_nullable_to_non_nullable
as int,serviceName: null == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
