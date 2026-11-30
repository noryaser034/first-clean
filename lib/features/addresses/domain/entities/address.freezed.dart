// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Address {

 int get addressID; String get phoneNumber; String get streetName; String get area; String get buildingNumber; String get apartmentNumber; String get landmark;
/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressCopyWith<Address> get copyWith => _$AddressCopyWithImpl<Address>(this as Address, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Address;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Address&&(identical(other.addressID, _this.addressID) || other.addressID == _this.addressID)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.streetName, _this.streetName) || other.streetName == _this.streetName)&&(identical(other.area, _this.area) || other.area == _this.area)&&(identical(other.buildingNumber, _this.buildingNumber) || other.buildingNumber == _this.buildingNumber)&&(identical(other.apartmentNumber, _this.apartmentNumber) || other.apartmentNumber == _this.apartmentNumber)&&(identical(other.landmark, _this.landmark) || other.landmark == _this.landmark));
}


@override
int get hashCode {
  final _this = this as Address;
  return Object.hash(runtimeType,_this.addressID,_this.phoneNumber,_this.streetName,_this.area,_this.buildingNumber,_this.apartmentNumber,_this.landmark);
}

@override
String toString() {
  final _this = this as Address;
  return 'Address(addressID: ${_this.addressID}, phoneNumber: ${_this.phoneNumber}, streetName: ${_this.streetName}, area: ${_this.area}, buildingNumber: ${_this.buildingNumber}, apartmentNumber: ${_this.apartmentNumber}, landmark: ${_this.landmark})';
}


}

/// @nodoc
abstract mixin class $AddressCopyWith<$Res>  {
  factory $AddressCopyWith(Address value, $Res Function(Address) _then) = _$AddressCopyWithImpl;
@useResult
$Res call({
 int addressID, String phoneNumber, String streetName, String area, String buildingNumber, String apartmentNumber, String landmark
});




}
/// @nodoc
class _$AddressCopyWithImpl<$Res>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._self, this._then);

  final Address _self;
  final $Res Function(Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? addressID = null,Object? phoneNumber = null,Object? streetName = null,Object? area = null,Object? buildingNumber = null,Object? apartmentNumber = null,Object? landmark = null,}) {
  return _then(Address(
addressID: null == addressID ? _self.addressID : addressID // ignore: cast_nullable_to_non_nullable
as int,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,streetName: null == streetName ? _self.streetName : streetName // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,buildingNumber: null == buildingNumber ? _self.buildingNumber : buildingNumber // ignore: cast_nullable_to_non_nullable
as String,apartmentNumber: null == apartmentNumber ? _self.apartmentNumber : apartmentNumber // ignore: cast_nullable_to_non_nullable
as String,landmark: null == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Address].
extension AddressPatterns on Address {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Address value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Address() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Address value)  $default,){
final _that = this;
switch (_that) {
case _Address():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Address value)?  $default,){
final _that = this;
switch (_that) {
case _Address() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int addressID,  String phoneNumber,  String streetName,  String area,  String buildingNumber,  String apartmentNumber,  String landmark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.addressID,_that.phoneNumber,_that.streetName,_that.area,_that.buildingNumber,_that.apartmentNumber,_that.landmark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int addressID,  String phoneNumber,  String streetName,  String area,  String buildingNumber,  String apartmentNumber,  String landmark)  $default,) {final _that = this;
switch (_that) {
case _Address():
return $default(_that.addressID,_that.phoneNumber,_that.streetName,_that.area,_that.buildingNumber,_that.apartmentNumber,_that.landmark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int addressID,  String phoneNumber,  String streetName,  String area,  String buildingNumber,  String apartmentNumber,  String landmark)?  $default,) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.addressID,_that.phoneNumber,_that.streetName,_that.area,_that.buildingNumber,_that.apartmentNumber,_that.landmark);case _:
  return null;

}
}

}

/// @nodoc


class _Address implements Address {
  const _Address({required this.addressID, required this.phoneNumber, required this.streetName, required this.area, required this.buildingNumber, required this.apartmentNumber, this.landmark = ''});
  

@override final  int addressID;
@override final  String phoneNumber;
@override final  String streetName;
@override final  String area;
@override final  String buildingNumber;
@override final  String apartmentNumber;
@override@JsonKey() final  String landmark;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressCopyWith<_Address> get copyWith => __$AddressCopyWithImpl<_Address>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Address&&(identical(other.addressID, addressID) || other.addressID == addressID)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.streetName, streetName) || other.streetName == streetName)&&(identical(other.area, area) || other.area == area)&&(identical(other.buildingNumber, buildingNumber) || other.buildingNumber == buildingNumber)&&(identical(other.apartmentNumber, apartmentNumber) || other.apartmentNumber == apartmentNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark));
}


@override
int get hashCode {
    return Object.hash(runtimeType,addressID,phoneNumber,streetName,area,buildingNumber,apartmentNumber,landmark);
}

@override
String toString() {
    return 'Address(addressID: $addressID, phoneNumber: $phoneNumber, streetName: $streetName, area: $area, buildingNumber: $buildingNumber, apartmentNumber: $apartmentNumber, landmark: $landmark)';
}


}

/// @nodoc
abstract mixin class _$AddressCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressCopyWith(_Address value, $Res Function(_Address) _then) = __$AddressCopyWithImpl;
@override @useResult
$Res call({
 int addressID, String phoneNumber, String streetName, String area, String buildingNumber, String apartmentNumber, String landmark
});




}
/// @nodoc
class __$AddressCopyWithImpl<$Res>
    implements _$AddressCopyWith<$Res> {
  __$AddressCopyWithImpl(this._self, this._then);

  final _Address _self;
  final $Res Function(_Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? addressID = null,Object? phoneNumber = null,Object? streetName = null,Object? area = null,Object? buildingNumber = null,Object? apartmentNumber = null,Object? landmark = null,}) {
  return _then(_Address(
addressID: null == addressID ? _self.addressID : addressID // ignore: cast_nullable_to_non_nullable
as int,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,streetName: null == streetName ? _self.streetName : streetName // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,buildingNumber: null == buildingNumber ? _self.buildingNumber : buildingNumber // ignore: cast_nullable_to_non_nullable
as String,apartmentNumber: null == apartmentNumber ? _self.apartmentNumber : apartmentNumber // ignore: cast_nullable_to_non_nullable
as String,landmark: null == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
