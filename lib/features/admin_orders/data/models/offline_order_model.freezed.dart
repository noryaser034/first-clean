// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offline_order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OfflineOrderModel {

 String get fullName; String get phoneNumber; String get address; List<NewOrderItemModel> get items;
/// Create a copy of OfflineOrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineOrderModelCopyWith<OfflineOrderModel> get copyWith => _$OfflineOrderModelCopyWithImpl<OfflineOrderModel>(this as OfflineOrderModel, _$identity);

  /// Serializes this OfflineOrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfflineOrderModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineOrderModel&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.address, _this.address) || other.address == _this.address)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfflineOrderModel;
  return Object.hash(runtimeType,_this.fullName,_this.phoneNumber,_this.address,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as OfflineOrderModel;
  return 'OfflineOrderModel(fullName: ${_this.fullName}, phoneNumber: ${_this.phoneNumber}, address: ${_this.address}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $OfflineOrderModelCopyWith<$Res>  {
  factory $OfflineOrderModelCopyWith(OfflineOrderModel value, $Res Function(OfflineOrderModel) _then) = _$OfflineOrderModelCopyWithImpl;
@useResult
$Res call({
 String fullName, String phoneNumber, String address, List<NewOrderItemModel> items
});




}
/// @nodoc
class _$OfflineOrderModelCopyWithImpl<$Res>
    implements $OfflineOrderModelCopyWith<$Res> {
  _$OfflineOrderModelCopyWithImpl(this._self, this._then);

  final OfflineOrderModel _self;
  final $Res Function(OfflineOrderModel) _then;

/// Create a copy of OfflineOrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? phoneNumber = null,Object? address = null,Object? items = null,}) {
  return _then(OfflineOrderModel(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NewOrderItemModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [OfflineOrderModel].
extension OfflineOrderModelPatterns on OfflineOrderModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfflineOrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfflineOrderModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfflineOrderModel value)  $default,){
final _that = this;
switch (_that) {
case _OfflineOrderModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfflineOrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _OfflineOrderModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fullName,  String phoneNumber,  String address,  List<NewOrderItemModel> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfflineOrderModel() when $default != null:
return $default(_that.fullName,_that.phoneNumber,_that.address,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fullName,  String phoneNumber,  String address,  List<NewOrderItemModel> items)  $default,) {final _that = this;
switch (_that) {
case _OfflineOrderModel():
return $default(_that.fullName,_that.phoneNumber,_that.address,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fullName,  String phoneNumber,  String address,  List<NewOrderItemModel> items)?  $default,) {final _that = this;
switch (_that) {
case _OfflineOrderModel() when $default != null:
return $default(_that.fullName,_that.phoneNumber,_that.address,_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _OfflineOrderModel implements OfflineOrderModel {
  const _OfflineOrderModel({required this.fullName, required this.phoneNumber, required this.address, required  List<NewOrderItemModel> items}): _items = items;
  factory _OfflineOrderModel.fromJson(Map<String, dynamic> json) => _$OfflineOrderModelFromJson(json);

@override final  String fullName;
@override final  String phoneNumber;
@override final  String address;
 final  List<NewOrderItemModel> _items;
@override List<NewOrderItemModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of OfflineOrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineOrderModelCopyWith<_OfflineOrderModel> get copyWith => __$OfflineOrderModelCopyWithImpl<_OfflineOrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfflineOrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineOrderModel&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.address, address) || other.address == address)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fullName,phoneNumber,address,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'OfflineOrderModel(fullName: $fullName, phoneNumber: $phoneNumber, address: $address, items: $items)';
}


}

/// @nodoc
abstract mixin class _$OfflineOrderModelCopyWith<$Res> implements $OfflineOrderModelCopyWith<$Res> {
  factory _$OfflineOrderModelCopyWith(_OfflineOrderModel value, $Res Function(_OfflineOrderModel) _then) = __$OfflineOrderModelCopyWithImpl;
@override @useResult
$Res call({
 String fullName, String phoneNumber, String address, List<NewOrderItemModel> items
});




}
/// @nodoc
class __$OfflineOrderModelCopyWithImpl<$Res>
    implements _$OfflineOrderModelCopyWith<$Res> {
  __$OfflineOrderModelCopyWithImpl(this._self, this._then);

  final _OfflineOrderModel _self;
  final $Res Function(_OfflineOrderModel) _then;

/// Create a copy of OfflineOrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? phoneNumber = null,Object? address = null,Object? items = null,}) {
  return _then(_OfflineOrderModel(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NewOrderItemModel>,
  ));
}


}

// dart format on
