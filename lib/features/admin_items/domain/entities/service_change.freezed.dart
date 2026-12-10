// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServiceChange {

 int get itemServiceID; double get price; int get durationDays; bool get isDynamicPrice;
/// Create a copy of ServiceChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceChangeCopyWith<ServiceChange> get copyWith => _$ServiceChangeCopyWithImpl<ServiceChange>(this as ServiceChange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ServiceChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceChange&&(identical(other.itemServiceID, _this.itemServiceID) || other.itemServiceID == _this.itemServiceID)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.durationDays, _this.durationDays) || other.durationDays == _this.durationDays)&&(identical(other.isDynamicPrice, _this.isDynamicPrice) || other.isDynamicPrice == _this.isDynamicPrice));
}


@override
int get hashCode {
  final _this = this as ServiceChange;
  return Object.hash(runtimeType,_this.itemServiceID,_this.price,_this.durationDays,_this.isDynamicPrice);
}

@override
String toString() {
  final _this = this as ServiceChange;
  return 'ServiceChange(itemServiceID: ${_this.itemServiceID}, price: ${_this.price}, durationDays: ${_this.durationDays}, isDynamicPrice: ${_this.isDynamicPrice})';
}


}

/// @nodoc
abstract mixin class $ServiceChangeCopyWith<$Res>  {
  factory $ServiceChangeCopyWith(ServiceChange value, $Res Function(ServiceChange) _then) = _$ServiceChangeCopyWithImpl;
@useResult
$Res call({
 int itemServiceID, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class _$ServiceChangeCopyWithImpl<$Res>
    implements $ServiceChangeCopyWith<$Res> {
  _$ServiceChangeCopyWithImpl(this._self, this._then);

  final ServiceChange _self;
  final $Res Function(ServiceChange) _then;

/// Create a copy of ServiceChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemServiceID = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(ServiceChange(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceChange].
extension ServiceChangePatterns on ServiceChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceChange value)  $default,){
final _that = this;
switch (_that) {
case _ServiceChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceChange value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceChange() when $default != null:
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
case _ServiceChange() when $default != null:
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
case _ServiceChange():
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
case _ServiceChange() when $default != null:
return $default(_that.itemServiceID,_that.price,_that.durationDays,_that.isDynamicPrice);case _:
  return null;

}
}

}

/// @nodoc


class _ServiceChange implements ServiceChange {
  const _ServiceChange({required this.itemServiceID, required this.price, required this.durationDays, required this.isDynamicPrice});
  

@override final  int itemServiceID;
@override final  double price;
@override final  int durationDays;
@override final  bool isDynamicPrice;

/// Create a copy of ServiceChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceChangeCopyWith<_ServiceChange> get copyWith => __$ServiceChangeCopyWithImpl<_ServiceChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceChange&&(identical(other.itemServiceID, itemServiceID) || other.itemServiceID == itemServiceID)&&(identical(other.price, price) || other.price == price)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.isDynamicPrice, isDynamicPrice) || other.isDynamicPrice == isDynamicPrice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemServiceID,price,durationDays,isDynamicPrice);
}

@override
String toString() {
    return 'ServiceChange(itemServiceID: $itemServiceID, price: $price, durationDays: $durationDays, isDynamicPrice: $isDynamicPrice)';
}


}

/// @nodoc
abstract mixin class _$ServiceChangeCopyWith<$Res> implements $ServiceChangeCopyWith<$Res> {
  factory _$ServiceChangeCopyWith(_ServiceChange value, $Res Function(_ServiceChange) _then) = __$ServiceChangeCopyWithImpl;
@override @useResult
$Res call({
 int itemServiceID, double price, int durationDays, bool isDynamicPrice
});




}
/// @nodoc
class __$ServiceChangeCopyWithImpl<$Res>
    implements _$ServiceChangeCopyWith<$Res> {
  __$ServiceChangeCopyWithImpl(this._self, this._then);

  final _ServiceChange _self;
  final $Res Function(_ServiceChange) _then;

/// Create a copy of ServiceChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemServiceID = null,Object? price = null,Object? durationDays = null,Object? isDynamicPrice = null,}) {
  return _then(_ServiceChange(
itemServiceID: null == itemServiceID ? _self.itemServiceID : itemServiceID // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,isDynamicPrice: null == isDynamicPrice ? _self.isDynamicPrice : isDynamicPrice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
