// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddressModel {

 int get addressID; String get phoneNumber; String get streetName; String get area; String get buildingNumber; String get apartmentNumber; String? get landmark;
/// Create a copy of AddressModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressModelCopyWith<AddressModel> get copyWith => _$AddressModelCopyWithImpl<AddressModel>(this as AddressModel, _$identity);

  /// Serializes this AddressModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddressModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressModel&&(identical(other.addressID, _this.addressID) || other.addressID == _this.addressID)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.streetName, _this.streetName) || other.streetName == _this.streetName)&&(identical(other.area, _this.area) || other.area == _this.area)&&(identical(other.buildingNumber, _this.buildingNumber) || other.buildingNumber == _this.buildingNumber)&&(identical(other.apartmentNumber, _this.apartmentNumber) || other.apartmentNumber == _this.apartmentNumber)&&(identical(other.landmark, _this.landmark) || other.landmark == _this.landmark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddressModel;
  return Object.hash(runtimeType,_this.addressID,_this.phoneNumber,_this.streetName,_this.area,_this.buildingNumber,_this.apartmentNumber,_this.landmark);
}

@override
String toString() {
  final _this = this as AddressModel;
  return 'AddressModel(addressID: ${_this.addressID}, phoneNumber: ${_this.phoneNumber}, streetName: ${_this.streetName}, area: ${_this.area}, buildingNumber: ${_this.buildingNumber}, apartmentNumber: ${_this.apartmentNumber}, landmark: ${_this.landmark})';
}


}

/// @nodoc
abstract mixin class $AddressModelCopyWith<$Res>  {
  factory $AddressModelCopyWith(AddressModel value, $Res Function(AddressModel) _then) = _$AddressModelCopyWithImpl;
@useResult
$Res call({
 int addressID, String phoneNumber, String streetName, String area, String buildingNumber, String apartmentNumber, String? landmark
});




}
/// @nodoc
class _$AddressModelCopyWithImpl<$Res>
    implements $AddressModelCopyWith<$Res> {
  _$AddressModelCopyWithImpl(this._self, this._then);

  final AddressModel _self;
  final $Res Function(AddressModel) _then;

/// Create a copy of AddressModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? addressID = null,Object? phoneNumber = null,Object? streetName = null,Object? area = null,Object? buildingNumber = null,Object? apartmentNumber = null,Object? landmark = freezed,}) {
  return _then(AddressModel(
addressID: null == addressID ? _self.addressID : addressID // ignore: cast_nullable_to_non_nullable
as int,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,streetName: null == streetName ? _self.streetName : streetName // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,buildingNumber: null == buildingNumber ? _self.buildingNumber : buildingNumber // ignore: cast_nullable_to_non_nullable
as String,apartmentNumber: null == apartmentNumber ? _self.apartmentNumber : apartmentNumber // ignore: cast_nullable_to_non_nullable
as String,landmark: freezed == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddressModel].
extension AddressModelPatterns on AddressModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddressModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddressModel value)  $default,){
final _that = this;
switch (_that) {
case _AddressModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddressModel value)?  $default,){
final _that = this;
switch (_that) {
case _AddressModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int addressID,  String phoneNumber,  String streetName,  String area,  String buildingNumber,  String apartmentNumber,  String? landmark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int addressID,  String phoneNumber,  String streetName,  String area,  String buildingNumber,  String apartmentNumber,  String? landmark)  $default,) {final _that = this;
switch (_that) {
case _AddressModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int addressID,  String phoneNumber,  String streetName,  String area,  String buildingNumber,  String apartmentNumber,  String? landmark)?  $default,) {final _that = this;
switch (_that) {
case _AddressModel() when $default != null:
return $default(_that.addressID,_that.phoneNumber,_that.streetName,_that.area,_that.buildingNumber,_that.apartmentNumber,_that.landmark);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddressModel extends AddressModel {
  const _AddressModel({required this.addressID, required this.phoneNumber, required this.streetName, required this.area, required this.buildingNumber, required this.apartmentNumber, this.landmark}): super._();
  factory _AddressModel.fromJson(Map<String, dynamic> json) => _$AddressModelFromJson(json);

@override final  int addressID;
@override final  String phoneNumber;
@override final  String streetName;
@override final  String area;
@override final  String buildingNumber;
@override final  String apartmentNumber;
@override final  String? landmark;

/// Create a copy of AddressModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressModelCopyWith<_AddressModel> get copyWith => __$AddressModelCopyWithImpl<_AddressModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressModel&&(identical(other.addressID, addressID) || other.addressID == addressID)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.streetName, streetName) || other.streetName == streetName)&&(identical(other.area, area) || other.area == area)&&(identical(other.buildingNumber, buildingNumber) || other.buildingNumber == buildingNumber)&&(identical(other.apartmentNumber, apartmentNumber) || other.apartmentNumber == apartmentNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,addressID,phoneNumber,streetName,area,buildingNumber,apartmentNumber,landmark);
}

@override
String toString() {
    return 'AddressModel(addressID: $addressID, phoneNumber: $phoneNumber, streetName: $streetName, area: $area, buildingNumber: $buildingNumber, apartmentNumber: $apartmentNumber, landmark: $landmark)';
}


}

/// @nodoc
abstract mixin class _$AddressModelCopyWith<$Res> implements $AddressModelCopyWith<$Res> {
  factory _$AddressModelCopyWith(_AddressModel value, $Res Function(_AddressModel) _then) = __$AddressModelCopyWithImpl;
@override @useResult
$Res call({
 int addressID, String phoneNumber, String streetName, String area, String buildingNumber, String apartmentNumber, String? landmark
});




}
/// @nodoc
class __$AddressModelCopyWithImpl<$Res>
    implements _$AddressModelCopyWith<$Res> {
  __$AddressModelCopyWithImpl(this._self, this._then);

  final _AddressModel _self;
  final $Res Function(_AddressModel) _then;

/// Create a copy of AddressModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? addressID = null,Object? phoneNumber = null,Object? streetName = null,Object? area = null,Object? buildingNumber = null,Object? apartmentNumber = null,Object? landmark = freezed,}) {
  return _then(_AddressModel(
addressID: null == addressID ? _self.addressID : addressID // ignore: cast_nullable_to_non_nullable
as int,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,streetName: null == streetName ? _self.streetName : streetName // ignore: cast_nullable_to_non_nullable
as String,area: null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String,buildingNumber: null == buildingNumber ? _self.buildingNumber : buildingNumber // ignore: cast_nullable_to_non_nullable
as String,apartmentNumber: null == apartmentNumber ? _self.apartmentNumber : apartmentNumber // ignore: cast_nullable_to_non_nullable
as String,landmark: freezed == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
