// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NewOrderModel {

 int get addressID; String get couponCode; List<NewOrderItemModel> get items; bool get agreedToDynamicPricing;
/// Create a copy of NewOrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewOrderModelCopyWith<NewOrderModel> get copyWith => _$NewOrderModelCopyWithImpl<NewOrderModel>(this as NewOrderModel, _$identity);

  /// Serializes this NewOrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NewOrderModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewOrderModel&&(identical(other.addressID, _this.addressID) || other.addressID == _this.addressID)&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.agreedToDynamicPricing, _this.agreedToDynamicPricing) || other.agreedToDynamicPricing == _this.agreedToDynamicPricing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NewOrderModel;
  return Object.hash(runtimeType,_this.addressID,_this.couponCode,const DeepCollectionEquality().hash(_this.items),_this.agreedToDynamicPricing);
}

@override
String toString() {
  final _this = this as NewOrderModel;
  return 'NewOrderModel(addressID: ${_this.addressID}, couponCode: ${_this.couponCode}, items: ${_this.items}, agreedToDynamicPricing: ${_this.agreedToDynamicPricing})';
}


}

/// @nodoc
abstract mixin class $NewOrderModelCopyWith<$Res>  {
  factory $NewOrderModelCopyWith(NewOrderModel value, $Res Function(NewOrderModel) _then) = _$NewOrderModelCopyWithImpl;
@useResult
$Res call({
 int addressID, String couponCode, List<NewOrderItemModel> items, bool agreedToDynamicPricing
});




}
/// @nodoc
class _$NewOrderModelCopyWithImpl<$Res>
    implements $NewOrderModelCopyWith<$Res> {
  _$NewOrderModelCopyWithImpl(this._self, this._then);

  final NewOrderModel _self;
  final $Res Function(NewOrderModel) _then;

/// Create a copy of NewOrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? addressID = null,Object? couponCode = null,Object? items = null,Object? agreedToDynamicPricing = null,}) {
  return _then(NewOrderModel(
addressID: null == addressID ? _self.addressID : addressID // ignore: cast_nullable_to_non_nullable
as int,couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NewOrderItemModel>,agreedToDynamicPricing: null == agreedToDynamicPricing ? _self.agreedToDynamicPricing : agreedToDynamicPricing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NewOrderModel].
extension NewOrderModelPatterns on NewOrderModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewOrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewOrderModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewOrderModel value)  $default,){
final _that = this;
switch (_that) {
case _NewOrderModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewOrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _NewOrderModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int addressID,  String couponCode,  List<NewOrderItemModel> items,  bool agreedToDynamicPricing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewOrderModel() when $default != null:
return $default(_that.addressID,_that.couponCode,_that.items,_that.agreedToDynamicPricing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int addressID,  String couponCode,  List<NewOrderItemModel> items,  bool agreedToDynamicPricing)  $default,) {final _that = this;
switch (_that) {
case _NewOrderModel():
return $default(_that.addressID,_that.couponCode,_that.items,_that.agreedToDynamicPricing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int addressID,  String couponCode,  List<NewOrderItemModel> items,  bool agreedToDynamicPricing)?  $default,) {final _that = this;
switch (_that) {
case _NewOrderModel() when $default != null:
return $default(_that.addressID,_that.couponCode,_that.items,_that.agreedToDynamicPricing);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _NewOrderModel implements NewOrderModel {
  const _NewOrderModel({required this.addressID, required this.couponCode, required  List<NewOrderItemModel> items, this.agreedToDynamicPricing = false}): _items = items;
  factory _NewOrderModel.fromJson(Map<String, dynamic> json) => _$NewOrderModelFromJson(json);

@override final  int addressID;
@override final  String couponCode;
 final  List<NewOrderItemModel> _items;
@override List<NewOrderItemModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  bool agreedToDynamicPricing;

/// Create a copy of NewOrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewOrderModelCopyWith<_NewOrderModel> get copyWith => __$NewOrderModelCopyWithImpl<_NewOrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewOrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewOrderModel&&(identical(other.addressID, addressID) || other.addressID == addressID)&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.agreedToDynamicPricing, agreedToDynamicPricing) || other.agreedToDynamicPricing == agreedToDynamicPricing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,addressID,couponCode,const DeepCollectionEquality().hash(_items),agreedToDynamicPricing);
}

@override
String toString() {
    return 'NewOrderModel(addressID: $addressID, couponCode: $couponCode, items: $items, agreedToDynamicPricing: $agreedToDynamicPricing)';
}


}

/// @nodoc
abstract mixin class _$NewOrderModelCopyWith<$Res> implements $NewOrderModelCopyWith<$Res> {
  factory _$NewOrderModelCopyWith(_NewOrderModel value, $Res Function(_NewOrderModel) _then) = __$NewOrderModelCopyWithImpl;
@override @useResult
$Res call({
 int addressID, String couponCode, List<NewOrderItemModel> items, bool agreedToDynamicPricing
});




}
/// @nodoc
class __$NewOrderModelCopyWithImpl<$Res>
    implements _$NewOrderModelCopyWith<$Res> {
  __$NewOrderModelCopyWithImpl(this._self, this._then);

  final _NewOrderModel _self;
  final $Res Function(_NewOrderModel) _then;

/// Create a copy of NewOrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? addressID = null,Object? couponCode = null,Object? items = null,Object? agreedToDynamicPricing = null,}) {
  return _then(_NewOrderModel(
addressID: null == addressID ? _self.addressID : addressID // ignore: cast_nullable_to_non_nullable
as int,couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NewOrderItemModel>,agreedToDynamicPricing: null == agreedToDynamicPricing ? _self.agreedToDynamicPricing : agreedToDynamicPricing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
